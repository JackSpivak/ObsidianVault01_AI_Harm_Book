<#
.SYNOPSIS
    05-exporter (V5) - deterministic ledger -> SKOS/TTL.

.DESCRIPTION
    Reads a pipeline ledger JSON and writes:
      <run_id>.ttl                 the published graph
      <run_id>.export-report.json  status, counts, repairs, warnings, gates
      <run_id>.roster.md           verbatim roster render

    Behaviour is the contract in modules/05-exporter.md. Every rule there is a
    program rule: fixed order, fixed formatting, verbatim strings, no clock, no
    randomness, no host paths. The script is the stage; the model runs it and
    audits the report.

    Gates: schema, coverage, reference, identity, fidelity. A failed gate writes
    no TTL. The report is written either way.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.

.PARAMETER OutDir
    Output directory. Defaults to the ledger's directory.

.PARAMETER SchemaPath
    ho-def.ttl. Defaults to the vault copy.

.PARAMETER SpecPath
    concept-property-spec.json. Defaults to the skill copy. The single source for
    property names, ledger field mapping, render form, cardinality and budgets.

.PARAMETER Force
    Overwrite existing <run_id>.ttl / .roster.md. The report is always overwritten.

.EXAMPLE
    .\export-ttl.ps1 ..\..\..\runs\harm_pipeline_runs\hovoc-v4-ancient-council-20261208-01.ledger.json -OutDir $env:TEMP\hovoc-export
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$LedgerPath,

    [string]$OutDir = "",

    [string]$SchemaPath = "",

    [string]$SpecPath = "",

    # D16 (parked): the ho: schema namespace is provisional and unregistered.
    # Single source for the IRI; a later rename is this one value plus ho-def.ttl
    # and schemas/concept-property-spec.json, then a regeneration.
    [string]$SchemaBaseIri = "https://w3id.org/ho/def",

    [switch]$Force
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"

# PowerShell 5.1 implementation notes - do not "simplify" these away:
# - @($list) over a List[object] holding ordered dictionaries trips a binder bug
#   ("Argument types do not match"). Use $list.ToArray().
# - A command call used as a hashtable-literal value must be parenthesised:
#   key = (Split-Path -Leaf $x), never key = Split-Path -Leaf $x.
# - ConvertTo-Json rejects non-string dictionary keys; stringify keyed maps
#   (the depth histogram is rebuilt as an ordered dictionary with string keys).
# - The default execution policy blocks local .ps1 files on this machine.
#   Invoke with: powershell -NoProfile -ExecutionPolicy Bypass -File .\export-ttl.ps1 ...
# - Sort-Object over a PSCustomObject key silently does nothing; use Sort-Obj-Natural.

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------

$scriptRoot = $PSScriptRoot
if (-not $scriptRoot) { $scriptRoot = (Get-Location).Path }
$skillRoot = Split-Path -Parent $scriptRoot
$vaultRoot = Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $skillRoot))

if (-not $SchemaPath) {
    $SchemaPath = Join-Path $vaultRoot "01_Harm_Ontology_Engine\v0.03.01\05_Schema_and_Technical\ho-def.ttl"
}
if (-not $SpecPath) {
    $SpecPath = Join-Path $skillRoot "schemas\concept-property-spec.json"
}
if (-not $OutDir) {
    $OutDir = Split-Path -Parent (Resolve-Path $LedgerPath).Path
}

foreach ($p in @($SchemaPath, $SpecPath, $LedgerPath)) {
    if (-not (Test-Path -LiteralPath $p)) { throw "Not found: $p" }
}
if (-not (Test-Path -LiteralPath $OutDir)) {
    New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
}

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

function Esc-Literal {
    param([string]$s)
    if ($null -eq $s) { return "" }
    $s = $s.Replace("`r`n", "`n").Replace("`r", "`n")
    $s = $s.Replace('\', '\\')
    $s = $s.Replace('"', '\"')
    $s = $s.Replace("`t", '\t')
    $s = $s.Replace("`n", '\n')
    return $s
}

function Lit-Text  { param([string]$s) return '"' + (Esc-Literal $s) + '"@en' }
function Lit-Plain { param([string]$s) return '"' + (Esc-Literal $s) + '"' }
function Lit-Int   { param($n) return '"' + ([string]$n) + '"^^xsd:integer' }
function Lit-Dec   { param($n) return '"' + ([string]([double]$n).ToString("0.00", [System.Globalization.CultureInfo]::InvariantCulture)) + '"^^xsd:decimal' }
function Lit-Bool  { param($b) if ($b) { return '"true"^^xsd:boolean' } else { return '"false"^^xsd:boolean' } }

function Is-Blank {
    param($v)
    if ($null -eq $v) { return $true }
    if ($v -is [string]) { return ($v.Trim().Length -eq 0) }
    if ($v -is [System.Collections.IEnumerable]) { return (@($v).Count -eq 0) }
    return $false
}

# Strict-mode-safe property read: absent key yields $null instead of throwing.
function Get-Prop {
    param($obj, [string]$name)
    if ($null -eq $obj) { return $null }
    if ($obj.PSObject.Properties.Name -contains $name) { return $obj.$name }
    return $null
}

# Natural sort: CP-2 before CP-10, pass-1 before pass-10.
function Get-NaturalKey {
    param([string]$id)
    $m = [regex]::Match($id, '^(.*?)(\d+)$')
    if ($m.Success) {
        return @{ prefix = $m.Groups[1].Value; num = [int]$m.Groups[2].Value; raw = $id }
    }
    return @{ prefix = $id; num = -1; raw = $id }
}

function Sort-Natural {
    param($items)
    $list = @($items) | ForEach-Object { [pscustomobject](Get-NaturalKey ([string]$_)) }
    return @($list | Sort-Object prefix, num, raw | ForEach-Object { $_.raw })
}

# Natural order over objects, keyed on one field (CP-2 before CP-10).
function Sort-Obj-Natural {
    param($items, [string]$field)
    $keyed = @($items) | ForEach-Object {
        $k = Get-NaturalKey ([string](Get-Prop $_ $field))
        [pscustomobject]@{ prefix = $k.prefix; num = $k.num; raw = $k.raw; item = $_ }
    }
    return @($keyed | Sort-Object prefix, num, raw | ForEach-Object { $_.item })
}

function Add-Repair {
    param([string]$kind, [string]$subject, [string]$predicate, [string]$object, [string]$reason)
    $script:repairs.Add([ordered]@{
            kind = $kind; subject = $subject; predicate = $predicate; object = $object; reason = $reason
        }) | Out-Null
}

function Add-Warning {
    param([string]$code, [string]$message, [string]$subject = "")
    $script:warnings.Add([ordered]@{ code = $code; subject = $subject; message = $message }) | Out-Null
}

function Word-Count {
    param([string]$s)
    if ([string]::IsNullOrWhiteSpace($s)) { return 0 }
    $clean = ($s -split "`n" | ForEach-Object { $_ -replace '^\s*(?:[-*+]|\d+[.)])\s+', '' }) -join ' '
    return (@($clean -split '\s+' | Where-Object { $_ -ne '' }).Count)
}

# ---------------------------------------------------------------------------
# Load inputs
# ---------------------------------------------------------------------------

$ledger = Get-Content -LiteralPath $LedgerPath -Raw -Encoding UTF8 | ConvertFrom-Json
$spec = Get-Content -LiteralPath $SpecPath -Raw -Encoding UTF8 | ConvertFrom-Json
$schemaText = Get-Content -LiteralPath $SchemaPath -Raw -Encoding UTF8
$schemaVersion = "unknown"
$versionMatch = [regex]::Match($schemaText, 'owl:versionInfo\s+"([^"]+)"')
if ($versionMatch.Success) { $schemaVersion = $versionMatch.Groups[1].Value }
$schemaRef = "$SchemaBaseIri (ho-def.ttl, owl:versionInfo " + $schemaVersion + ")"

$specProps = @{}
$specByLedgerField = @{}
$specByArray = @($spec.properties)
foreach ($p in $specByArray) {
    $specProps[$p.property] = $p
    $ledgerField = [string](Get-Prop $p 'ledger_field')
    $inBlock = Get-Prop $p 'in_metadata_block'
    if ($ledgerField -and ($null -eq $inBlock -or $inBlock -ne $false)) {
        $specByLedgerField[$ledgerField] = $p
    }
}
# Pre-2026-12-11 keys that were never SKOS terms are renamed on read, in addition
# to the older hovoc: -> ho: migration in Resolve-MetadataKey.
$legacyKeyAliases = @{}
if (($spec.PSObject.Properties.Name -contains "legacy_key_aliases") -and $spec.legacy_key_aliases) {
    foreach ($a in $spec.legacy_key_aliases.PSObject.Properties) { $legacyKeyAliases[[string]$a.Name] = [string]$a.Value }
}
$broaderCategoryExempt = @()
if ($spec.PSObject.Properties.Name -contains "editorial_broader_harm_category_exemptions") {
    $broaderCategoryExempt = @($spec.editorial_broader_harm_category_exemptions)
}

# Declared ho: predicates, in declaration order (this is the export order rule).
$hoOrder = New-Object System.Collections.Generic.List[string]
$hoDeclared = @{}
foreach ($m in [regex]::Matches($schemaText, '(?m)^ho:([A-Za-z0-9_]+)\s+a\s+')) {
    $term = "ho:" + $m.Groups[1].Value
    if (-not $hoDeclared.ContainsKey($term)) {
        $hoDeclared[$term] = $true
        $hoOrder.Add($term)
    }
}

$w3c = '^(skos|dcterms|prov|rdf|rdfs|owl|xsd):'

$rankEarly = @{
    'rdf:type' = 0; 'skos:prefLabel' = 1; 'skos:altLabel' = 2
    'skos:definition' = 3; 'skos:scopeNote' = 4; 'skos:note' = 5
    'skos:example' = 6; 'skos:editorialNote' = 7; 'skos:historyNote' = 8
}
$rankLate = @{ 'skos:broader' = 70; 'skos:narrower' = 71; 'skos:related' = 72; 'skos:closeMatch' = 73 }

function Get-PredicateRank {
    param([string]$p)
    if ($rankEarly.ContainsKey($p)) { return [int]$rankEarly[$p] }
    $i = $hoOrder.IndexOf($p)
    if ($i -ge 0) { return (10 + $i) }
    if ($rankLate.ContainsKey($p)) { return [int]$rankLate[$p] }
    if ($p.StartsWith("dcterms:")) { return 80 }
    return 90
}

$repairs = New-Object System.Collections.Generic.List[object]
$warnings = New-Object System.Collections.Generic.List[object]
$fatal = New-Object System.Collections.Generic.List[string]
$fidelityErrors = New-Object System.Collections.Generic.List[string]
$gateResults = [ordered]@{
    precondition = "not run"; schema = "not run"; coverage = "not run"; reference = "not run"; identity = "not run"; fidelity = "not run"
}

# ---------------------------------------------------------------------------
# Ledger shape
# ---------------------------------------------------------------------------

$runId = [string]$ledger.run_id
if ([string]::IsNullOrWhiteSpace($runId)) { $fatal.Add("precondition: ledger.run_id is missing") }

$schemeIri = ""
$schemeLabel = ""
if ($ledger.PSObject.Properties.Name -contains "scheme" -and $ledger.scheme) {
    $schemeIri = [string]$ledger.scheme.scheme_iri
    $schemeLabel = [string]$ledger.scheme.scheme_label
}
if ([string]::IsNullOrWhiteSpace($schemeIri)) {
    $fatal.Add("precondition: scheme.scheme_iri is missing - catalog identity is required and is never guessed")
} elseif (-not $schemeIri.EndsWith("/")) {
    $fatal.Add("precondition: scheme.scheme_iri must end with '/' - individuals are minted as <scheme_iri><id>")
}

$members = @($ledger.roster)
$inventory = @($ledger.raw_inventory)
$concepts = @($ledger.concepts)

# An empty or absent array must become an empty array, never $null: an if-branch that
# emits nothing assigns $null, and $null.Count throws under Set-StrictMode.
function Get-LedgerArray {
    param($ledger, [string]$name)
    if ($ledger.PSObject.Properties.Name -contains $name -and $null -ne $ledger.$name) {
        # Unary comma: PowerShell unrolls a returned array, so an empty one would become $null.
        return , @($ledger.$name)
    }
    return , @()
}

$dissents = Get-LedgerArray $ledger "dissents"
$passes = Get-LedgerArray $ledger "iteration_log"
$turns = Get-LedgerArray $ledger "turns"
$deltas = Get-LedgerArray $ledger "candidate_deltas"
$projections = Get-LedgerArray $ledger "projections"

# ---------------------------------------------------------------------------
# Coverage gate - known keys per object type
# ---------------------------------------------------------------------------

$knownTop = @('run_id', 'domain', 'run_seed', 'deliberation_mode', 'active_stage', 'completed_stages',
    'trajectory_hash', 'scheme', 'persona_budget', 'roster', 'raw_inventory', 'projections', 'turns', 'hint_rejections',
    'candidate_deltas', 'saturation_notes', 'iteration_log', 'concepts', 'dissents', 'critiques',
    'concept_proposals', 'proposal_batches', 'trace_readings', 'admission', 'rejection_summary', 'admission_recommendations')
$knownScheme = @('scheme_iri', 'scheme_label')
$knownMember = @('id', 'historical_figure', 'tradition', 'archetype', 'dimensions',
    'dimension_word_counts', 'rival_ids', 'centroid_note')
$knownDims = @('core_perspective', 'mental_models', 'communication_style', 'rules_of_engagement', 'blind_spots_and_friction')
$knownInv = @('inventory_id', 'prefLabel', 'tradition', 'archetype', 'author_figure', 'source_text',
    'verb_of_injury', 'harm_category_mechanism', 'domain_of_impact', 'harm_category_target_of_impact', 'harm_category_dimension_of_impact', 'extraction_notes')
$knownConcept = @('id', 'prefLabel', 'tradition', 'archetype', 'author_figure', 'source_member_id', 'source_text', 'harm_category_mechanism',
    'harm_category_target_of_impact', 'harm_category_dimension_of_impact', 'debate_origin', 'neighbor_notes', 'saturation_notes', 'broader_ids', 'narrower_ids',
    'related_ids', 'close_match_ids', 'top_concept_justification', 'admitted_from_proposal_id', 'trace_attests', 'source_material', 'judgment_signature', 'status', 'properties', 'metadata_15',
    'last_changed_pass', 'absorbed_into')
$knownDissent = @('dissent_id', 'turn_ids', 'concept_ids', 'member_ids', 'opposing_traditions',
    'target_claim_or_recommendation', 'non_negotiable_principle', 'failure_mode',
    'conditions_under_which_it_holds', 'summary', 'disposition', 'disposition_reason')
$knownPass = @('pass_number', 'new_concepts_added', 'marginal_yield_pct', 'saturation_reached', 'saturation_gate', 'notes')
$knownTurn = @('turn_id', 'round', 'turn_kind', 'prompted_by_turn_id', 'engages_claim_turn_id', 'substantive',
    'speaker_member_id', 'move', 'target_turn_id', 'target_speaker_member_id',
    'target_claim', 'steelman', 'latched_premise', 'anti_centroid_entry', 'response', 'consequence',
    'seeded_choice', 'override_reason', 'reassigned_from', 'grounded_in')
$knownDelta = @('delta_id', 'turn_id', 'round', 'speaker_member_id', 'delta_type', 'target_concept_ids',
    'proposed_label', 'mechanism', 'evidence_anchor', 'rationale', 'disposition', 'disposition_reason',
    'merged_into_delta_id')
$knownProjection = @('member_id', 'grounded_in', 'projection')

$coverageErrors = New-Object System.Collections.Generic.List[string]

function Test-Keys {
    param($obj, $known, [string]$where)
    foreach ($name in $obj.PSObject.Properties.Name) {
        if ($known -notcontains $name) { $coverageErrors.Add("$where has unmapped key '$name'") }
    }
}

foreach ($name in $ledger.PSObject.Properties.Name) {
    if ($knownTop -notcontains $name) { $coverageErrors.Add("ledger has unmapped top-level key '$name'") }
}
if ($ledger.PSObject.Properties.Name -contains "scheme" -and $ledger.scheme) { Test-Keys $ledger.scheme $knownScheme "scheme" }
foreach ($m in $members) {
    Test-Keys $m $knownMember ("roster[" + $m.id + "]")
    if ($m.PSObject.Properties.Name -contains "dimensions" -and $m.dimensions) {
        Test-Keys $m.dimensions $knownDims ("roster[" + $m.id + "].dimensions")
    }
    if ($m.PSObject.Properties.Name -contains "dimension_word_counts" -and $m.dimension_word_counts) {
        Test-Keys $m.dimension_word_counts $knownDims ("roster[" + $m.id + "].dimension_word_counts")
    }
}
foreach ($i in $inventory) { Test-Keys $i $knownInv ("raw_inventory[" + $i.inventory_id + "]") }
foreach ($c in $concepts) { Test-Keys $c $knownConcept ("concepts[" + $c.id + "]") }
foreach ($d in $dissents) { Test-Keys $d $knownDissent ("dissents[" + $d.dissent_id + "]") }
foreach ($p in $passes) { Test-Keys $p $knownPass ("iteration_log[" + $p.pass_number + "]") }
foreach ($t in $turns) { Test-Keys $t $knownTurn ("turns[" + $t.turn_id + "]") }
foreach ($d in $deltas) { Test-Keys $d $knownDelta ("candidate_deltas[" + $d.delta_id + "]") }
foreach ($pr in $projections) { Test-Keys $pr $knownProjection ("projections[" + $pr.member_id + "]") }

# ---------------------------------------------------------------------------
# Identity gate
# ---------------------------------------------------------------------------

function Test-Unique {
    param($items, [string]$field, [string]$label, [string]$where)
    $seen = @{}
    foreach ($i in $items) {
        $v = [string]$i.$field
        if ([string]::IsNullOrWhiteSpace($v)) { $script:fatal.Add("identity: $where item missing $field"); continue }
        if ($seen.ContainsKey($v)) { $script:fatal.Add("identity: $where duplicate $field '$v'") } else { $seen[$v] = $true }
    }
    return $seen
}

$memberIds = Test-Unique $members 'id' 'member' 'roster'
$conceptIds = Test-Unique $concepts 'id' 'concept' 'concepts'
$dissentIds = Test-Unique $dissents 'dissent_id' 'dissent' 'dissents'
$passIds = Test-Unique $passes 'pass_number' 'pass_number' 'iteration_log'

$identityErrors = @($fatal | Where-Object { $_ -like "identity:*" })
if ($identityErrors.Count -eq 0) { $gateResults.identity = "pass" } else { $gateResults.identity = "fail" }

# ---------------------------------------------------------------------------
# Reference gate inputs + repairs
# ---------------------------------------------------------------------------

$conceptById = @{}
foreach ($c in $concepts) { $conceptById[[string]$c.id] = $c }
$memberById = @{}
foreach ($m in $members) { $memberById[[string]$m.id] = $m }

function Get-Array {
    param($obj, [string]$name)
    if ($null -eq $obj) { return @() }
    if (-not ($obj.PSObject.Properties.Name -contains $name)) { return @() }
    return @($obj.$name | Where-Object { -not (Is-Blank $_) })
}

# broader edges: authoritative. narrower_ids are reconciled against them.
$broader = @{}
$narrowerClaimed = @{}
foreach ($c in $concepts) {
    $id = [string]$c.id
    $broader[$id] = New-Object System.Collections.Generic.List[string]
    $narrowerClaimed[$id] = New-Object System.Collections.Generic.List[string]
}

foreach ($c in $concepts) {
    $id = [string]$c.id
    foreach ($b in (Get-Array $c 'broader_ids')) {
        $b = [string]$b
        if (-not $conceptById.ContainsKey($b)) {
            Add-Repair "dropped" $id "skos:broader" $b "target concept absent from ledger"
        } elseif ($b -eq $id) {
            Add-Repair "dropped" $id "skos:broader" $b "self-loop"
        } elseif (-not $broader[$id].Contains($b)) {
            $broader[$id].Add($b)
        }
    }
    foreach ($n in (Get-Array $c 'narrower_ids')) {
        $n = [string]$n
        if (-not $conceptById.ContainsKey($n)) {
            Add-Repair "dropped" $id "skos:narrower" $n "target concept absent from ledger"
        } elseif (-not $narrowerClaimed[$id].Contains($n)) {
            $narrowerClaimed[$id].Add($n)
        }
    }
}

# broader wins over a disagreeing narrower.
foreach ($parentId in @($narrowerClaimed.Keys)) {
    foreach ($childId in @($narrowerClaimed[$parentId])) {
        $childBroader = @($broader[$childId])
        if ($childBroader -contains $parentId) { continue }
        if ($childBroader.Count -eq 0) {
            $broader[$childId].Add($parentId)
            Add-Repair "added" $childId "skos:broader" $parentId "inverse of asserted skos:narrower"
        } else {
            Add-Repair "dropped" $parentId "skos:narrower" $childId "broader_ids authoritative: $childId is placed under " + ($childBroader -join ", ")
        }
    }
}

# v5: filter broader edges by admission edge decisions (attested only; redundant/rejected not exported).
# v5: filter broader edges by admission edge decisions (attested only; redundant/rejected not exported).
$admissionRecords = Get-Array $ledger 'admission'
$edgeDecisionIndex = @{}
foreach ($a in $admissionRecords) {
    foreach ($ed in (Get-Array $a 'edge_decisions')) {
        $child = [string](Get-Prop $ed 'child')
        $grouping = [string](Get-Prop $ed 'grouping')
        $decision = [string](Get-Prop $ed 'decision')
        if ([string]::IsNullOrWhiteSpace($child) -or [string]::IsNullOrWhiteSpace($grouping)) { continue }
        $k = "$child|$grouping"
        $edgeDecisionIndex[$k] = $ed
    }
}
if ($admissionRecords.Count -gt 0) {
    foreach ($id in @($broader.Keys)) {
        $kept = New-Object System.Collections.Generic.List[string]
        foreach ($p in @($broader[$id])) {
            $k = "$id|$p"
            if ($edgeDecisionIndex.ContainsKey($k)) {
                $ed = $edgeDecisionIndex[$k]
                $decision = [string](Get-Prop $ed 'decision')
                if ($decision -eq 'attested') {
                    if (-not $kept.Contains($p)) { $kept.Add($p) }
                } elseif ($decision -eq 'redundant') {
                    Add-Repair "dropped" $id "skos:broader" $p "v5: edge marked redundant in admission.edge_decisions (kept in record, not exported)"
                } elseif ($decision -eq 'rejected') {
                    Add-Repair "dropped" $id "skos:broader" $p "v5: edge rejected in admission.edge_decisions"
                } else {
                    Add-Warning "invalid_edge_decision" "concepts[$id] broader '$p' has unknown admission edge decision '$decision'" $id
                }
            } else {
                if (-not $kept.Contains($p)) { $kept.Add($p) }
                Add-Warning "unattested_edge_export" "concepts[$id] broader '$p' has no matching admission.edge_decisions record; exported as legacy fallback" $id
            }
        }
        $broader[$id] = $kept
    }
    $redundantCount = 0; $rejectedCount = 0; $attestedCount = 0
    foreach ($k in $edgeDecisionIndex.Keys) { $d=[string](Get-Prop $edgeDecisionIndex[$k] 'decision'); if($d -eq 'redundant'){$redundantCount++} elseif($d -eq 'rejected'){$rejectedCount++} elseif($d -eq 'attested'){$attestedCount++} }
    Add-Warning "admission_edge_summary" "admission edge decisions: attested=$attestedCount redundant=$redundantCount rejected=$rejectedCount (redundant/rejected not exported)" ""
}

# Ancestor closure with cycle guard.
function Get-Ancestors {
    param([string]$id, $acc, $path)
    foreach ($p in @($broader[$id])) {
        if ($path -contains $p) {
            Add-Repair "dropped" $id "skos:broader" $p "cycle"
            continue
        }
        if (-not $acc.Contains($p)) {
            $acc[$p] = $true
            Get-Ancestors $p $acc ($path + $p)
        }
    }
}
$ancestors = @{}
foreach ($c in $concepts) {
    $id = [string]$c.id
    $acc = @{}
    Get-Ancestors $id $acc @($id)
    $ancestors[$id] = $acc
}

# related + closeMatch: symmetrize, then apply SKOS S27.
$related = @{}
$closeMatch = @{}
foreach ($c in $concepts) {
    $related[[string]$c.id] = New-Object System.Collections.Generic.List[string]
    $closeMatch[[string]$c.id] = New-Object System.Collections.Generic.List[string]
}

function Add-SymmetricEdge {
    param($map, [string]$a, [string]$b, [string]$predicate)
    if ($a -eq $b) { Add-Repair "dropped" $a $predicate $b "self-loop"; return }
    if (-not $map.ContainsKey($a) -or -not $map.ContainsKey($b)) {
        Add-Repair "dropped" $a $predicate $b "target concept absent from ledger"; return
    }
    if (-not $map[$a].Contains($b)) { $map[$a].Add($b) }
    if (-not $map[$b].Contains($a)) {
        $map[$b].Add($a)
        Add-Repair "symmetrized" $b $predicate $a "inverse asserted"
    }
}

foreach ($c in $concepts) {
    $id = [string]$c.id
    foreach ($r in (Get-Array $c 'related_ids')) { Add-SymmetricEdge $related $id ([string]$r) 'skos:related' }
    foreach ($r in (Get-Array $c 'close_match_ids')) { Add-SymmetricEdge $closeMatch $id ([string]$r) 'skos:closeMatch' }
}

# S27: related between two concepts already joined by a broader path is dropped.
$survivingRelated = @{}
foreach ($c in $concepts) {
    $id = [string]$c.id
    $survivingRelated[$id] = New-Object System.Collections.Generic.List[string]
    foreach ($r in @($related[$id])) {
        $isPath = ($ancestors[$id].ContainsKey($r)) -or ($ancestors[$r].ContainsKey($id))
        if ($isPath) {
            Add-Repair "dropped" $id "skos:related" $r "duplicates a broader path (SKOS S27)"
        } else {
            $survivingRelated[$id].Add($r)
        }
    }
}

# ho:clashesWith: symmetric over roster; dangling rivals dropped.
$clashes = @{}
foreach ($m in $members) { $clashes[[string]$m.id] = New-Object System.Collections.Generic.List[string] }
foreach ($m in $members) {
    $id = [string]$m.id
    $rivals = Get-Array $m 'rival_ids'
    foreach ($r in $rivals) {
        $r = [string]$r
        if (-not $memberById.ContainsKey($r)) {
            Add-Repair "dropped" $id "ho:clashesWith" $r "rival id absent from roster"
        } elseif ($r -eq $id) {
            Add-Repair "dropped" $id "ho:clashesWith" $r "self-loop"
        } else {
            if (-not $clashes[$id].Contains($r)) { $clashes[$id].Add($r) }
            if (-not $clashes[$r].Contains($id)) {
                $clashes[$r].Add($id)
                Add-Repair "symmetrized" $r "ho:clashesWith" $id "inverse asserted"
            }
        }
    }
}

# ---------------------------------------------------------------------------
# Predicate map builder
# ---------------------------------------------------------------------------

function New-PredMap { return @{} }

function Add-Triple {
    param($map, [string]$predicate, [string]$rendered)
    if (-not $map.ContainsKey($predicate)) {
        $map[$predicate] = New-Object System.Collections.Generic.List[string]
    }
    if (-not $map[$predicate].Contains($rendered)) { $map[$predicate].Add($rendered) }
}

function Add-Text {
    param($map, [string]$predicate, $value, [string]$subjectForWarning = "")
    if (Is-Blank $value) { return }
    $s = [string]$value
    Add-Triple $map $predicate (Lit-Text $s)
}

function Add-Plain {
    param($map, [string]$predicate, $value)
    if (Is-Blank $value) { return }
    Add-Triple $map $predicate (Lit-Plain ([string]$value))
}

function Get-Iri {
    param([string]$local)
    return "hovoc:" + $local
}

# metadata_15 key -> predicate, with legacy hovoc: aliases migrated and logged.
function Resolve-MetadataKey {
    param([string]$key, [string]$subject)
    $predicate = $key
    if ($key.StartsWith("hovoc:")) {
        $predicate = "ho:" + $key.Substring(6)
        Add-Repair "migrated" $subject $key $predicate "legacy hovoc: predicate key renamed to ho: (D14)"
    }
    return $predicate
}

$ttl = New-Object System.Text.StringBuilder
$tripleCount = 0
$byPredicate = @{}
$subjects = New-Object System.Collections.Generic.List[object]

function Add-Subject {
    param([string]$iri, $map)
    $script:subjects.Add([pscustomobject]@{ iri = $iri; map = $map }) | Out-Null
}

# ---------------------------------------------------------------------------
# Scheme subject
# ---------------------------------------------------------------------------

if ($fatal.Count -eq 0) {
    $m = New-PredMap
    Add-Triple $m "rdf:type" "skos:ConceptScheme"
    if (Is-Blank $schemeLabel) {
        Add-Warning "scheme_label_missing" "scheme.scheme_label is empty; the catalog has no skos:prefLabel" $schemeIri
    } else {
        Add-Text $m "skos:prefLabel" $schemeLabel
    }
    Add-Plain $m "dcterms:identifier" $runId
    Add-Text $m "skos:definition" $ledger.domain
    Add-Plain $m "ho:activeStage" $ledger.active_stage
    foreach ($s in @($ledger.completed_stages)) { Add-Plain $m "ho:completedStage" $s }
    foreach ($mb in (Sort-Natural @($members | ForEach-Object { [string]$_.id }))) { Add-Triple $m "ho:councilMember" (Get-Iri $mb) }
    foreach ($d in (Sort-Natural @($dissents | ForEach-Object { [string]$_.dissent_id }))) { Add-Triple $m "ho:dissent" (Get-Iri $d) }
    foreach ($p in (Sort-Natural @($passes | ForEach-Object { "pass-" + [string]$_.pass_number }))) { Add-Triple $m "ho:iterationPass" (Get-Iri $p) }
    Add-Subject ("<" + $schemeIri + ">") $m
}

# ---------------------------------------------------------------------------
# Roster subjects
# ---------------------------------------------------------------------------

$figureToMembers = @{}
foreach ($mb in $members) {
    $fig = [string]$mb.historical_figure
    if (-not $figureToMembers.ContainsKey($fig)) { $figureToMembers[$fig] = New-Object System.Collections.Generic.List[string] }
    $figureToMembers[$fig].Add([string]$mb.id)
}

foreach ($mb in (Sort-Obj-Natural $members 'id')) {
    $id = [string]$mb.id
    $m = New-PredMap
    Add-Triple $m "rdf:type" "ho:CouncilMember"
    Add-Text $m "skos:prefLabel" $mb.historical_figure
    Add-Text $m "ho:tradition" $mb.tradition
    Add-Text $m "ho:archetype" $mb.archetype

    $dims = Get-Prop $mb 'dimensions'
    if ($null -eq $dims) {
        $fatal.Add("roster[$id].dimensions is missing")
    } else {
        Add-Text $m "ho:corePerspective" (Get-Prop $dims 'core_perspective')
        Add-Text $m "ho:mentalModels" (Get-Prop $dims 'mental_models')
        Add-Text $m "ho:communicationStyle" (Get-Prop $dims 'communication_style')
        Add-Text $m "ho:rulesOfEngagement" (Get-Prop $dims 'rules_of_engagement')
        Add-Text $m "ho:blindSpotsAndFriction" (Get-Prop $dims 'blind_spots_and_friction')

        # Fidelity gate: recompute word counts and compare with the stored counts.
        $stored = $null
        if ($mb.PSObject.Properties.Name -contains "dimension_word_counts") { $stored = $mb.dimension_word_counts }
        $dimNames = [ordered]@{
            core_perspective = "core_perspective"; mental_models = "mental_models";
            communication_style = "communication_style"; rules_of_engagement = "rules_of_engagement";
            blind_spots_and_friction = "blind_spots_and_friction"
        }
        foreach ($k in $dimNames.Keys) {
            $actual = Word-Count ([string](Get-Prop $dims $k))
            if ($null -eq $stored) {
                Add-Warning "no_word_counts" "roster[$id].$k = $actual words; no stored dimension_word_counts to check (pre-D17 ledger)" $id
            } elseif ($stored.PSObject.Properties.Name -contains $k) {
                $expected = [int]$stored.$k
                if ($expected -ne $actual) {
                    $script:fidelityErrors.Add("roster[$id].$k stored $expected words, recomputed $actual") | Out-Null
                }
            } else {
                Add-Warning "no_word_count" "roster[$id].dimension_word_counts lacks '$k'" $id
            }
        }
    }

    foreach ($r in (Sort-Natural @($clashes[$id]))) { Add-Triple $m "ho:clashesWith" (Get-Iri $r) }

    $fig = [string]$mb.historical_figure
    if ($figureToMembers.ContainsKey($fig)) {
        $holders = @($figureToMembers[$fig])
        if ($holders.Count -eq 1) {
            foreach ($c in (Sort-Natural @($concepts | Where-Object { [string]$_.author_figure -eq $fig } | ForEach-Object { [string]$_.id }))) {
                Add-Triple $m "ho:producedConcept" (Get-Iri $c)
            }
        } else {
            Add-Warning "ambiguous_produced_concept" "figure '$fig' names $($holders.Count) members; ho:producedConcept not emitted" $id
        }
    }
    Add-Subject (Get-Iri $id) $m
}

# ---------------------------------------------------------------------------
# Raw inventory subjects
# ---------------------------------------------------------------------------

foreach ($item in (Sort-Obj-Natural $inventory 'inventory_id')) {
    $id = [string]$item.inventory_id
    $m = New-PredMap
    Add-Triple $m "rdf:type" "ho:RawInventoryItem"
    Add-Text $m "skos:prefLabel" $item.prefLabel
    Add-Text $m "ho:tradition" $item.tradition
    Add-Text $m "ho:archetype" $item.archetype
    Add-Text $m "ho:authorFigure" $item.author_figure
    Add-Text $m "dcterms:source" $item.source_text
    Add-Text $m "ho:verbOfInjury" $item.verb_of_injury
    Add-Text $m "ho:harmCategoryMechanism" $item.harm_category_mechanism
    $dom = Get-Prop $item 'domain_of_impact'; if (-not (Is-Blank $dom)) { Add-Text $m "ho:domainOfImpact" $dom } # legacy only
    Add-Text $m "skos:note" $item.extraction_notes
    Add-Subject (Get-Iri $id) $m
}

# ---------------------------------------------------------------------------
# Concept subjects
# ---------------------------------------------------------------------------

foreach ($c in (Sort-Obj-Natural $concepts 'id')) {
    $id = [string]$c.id
    $m = New-PredMap
    Add-Triple $m "rdf:type" "skos:Concept"

    # Canonical key is concept.properties. metadata_15 is the pre-2026-12-11 name;
    # it is read as legacy with a repair recorded, never silently.
    $metaSource = $null
    $metaSourceName = ""
    if (($c.PSObject.Properties.Name -contains "properties") -and $c.properties) {
        $metaSource = $c.properties
        $metaSourceName = "properties"
    } elseif (($c.PSObject.Properties.Name -contains "metadata_15") -and $c.metadata_15) {
        $metaSource = $c.metadata_15
        $metaSourceName = "metadata_15"
        Add-Repair "migrated" $id "concept.properties" "metadata_15" "legacy block name; read as concept.properties and to be rewritten on the next stage-04 pass"
    }

    $meta = @{}
    if ($null -ne $metaSource) {
        foreach ($prop in $metaSource.PSObject.Properties) {
            $key = [string]$prop.Name
            if ($legacyKeyAliases.ContainsKey($key)) {
                $renamed = $legacyKeyAliases[$key]
                Add-Repair "migrated" $id $key $renamed "legacy key is not a SKOS term; minted in ho: (D14)"
                $key = $renamed
            }
            $predicate = Resolve-MetadataKey $key $id
            $propSpec = $specProps[$predicate]
            if (-not $propSpec) {
                $coverageErrors.Add("concepts[$id].$metaSourceName key '$($prop.Name)' resolves to '$predicate', which is not in concept-property-spec.json")
                continue
            }
            if ((Get-Prop $propSpec 'in_metadata_block') -eq $false) {
                Add-Warning "structural_key_in_properties" "concepts[$id].$metaSourceName key '$predicate' is a structural/state property, not a properties entry; ignored" $id
                continue
            }
            if ($meta.ContainsKey($predicate) -and -not (Is-Blank $meta[$predicate]) -and ([string]$meta[$predicate] -ne [string]$prop.Value)) {
                Add-Warning "duplicate_metadata_key" "concepts[$id].$metaSourceName carries '$predicate' twice with different values; first kept" $id
                continue
            }
            if (-not $meta.ContainsKey($predicate)) { $meta[$predicate] = $prop.Value }
        }
    }

    # The properties block is authoritative; flat ledger fields fill gaps only,
    # and a disagreement is logged rather than resolved silently.
    foreach ($field in @($specByLedgerField.Keys | Sort-Object)) {
        $value = Get-Prop $c $field
        if (Is-Blank $value) { continue }
        $predicate = [string]$specByLedgerField[$field].property
        $metaVal = $null
        if ($meta.ContainsKey($predicate)) { $metaVal = $meta[$predicate] }
        $metaIsList = ($metaVal -is [System.Collections.IEnumerable]) -and -not ($metaVal -is [string])
        $flatIsList = ($value -is [System.Collections.IEnumerable]) -and -not ($value -is [string])
        if (-not $metaIsList -and -not $flatIsList -and -not (Is-Blank $metaVal) -and ([string]$metaVal -ne [string]$value)) {
            Add-Warning "flat_metadata_disagreement" "concepts[$id].$field flat value differs from $metaSourceName; $metaSourceName emitted" $id
        }
        if (-not $meta.ContainsKey($predicate) -or (Is-Blank $meta[$predicate])) { $meta[$predicate] = $value }
    }

    # Emit the descriptive block in predicate rank, then declaration order.
    # Structural edges are never read from here: they come from the edge sets.
    foreach ($k in @($meta.Keys | Sort-Object { Get-PredicateRank $_ }, { $_ })) {
        $v = $meta[$k]
        if (Is-Blank $v) {
            Add-Warning "empty_metadata_value" "concepts[$id].$k is empty; no triple emitted" $id
            continue
        }
        $values = if ($v -is [System.Collections.IEnumerable] -and -not ($v -is [string])) { @($v) } else { @($v) }
        $propSpec = $specProps[$k]
        $render = "text"
        if ($propSpec) {
            $declaredRender = [string](Get-Prop $propSpec 'render')
            if (-not [string]::IsNullOrWhiteSpace($declaredRender)) { $render = $declaredRender }
        }
        foreach ($item in $values) {
            if (Is-Blank $item) { continue }
            $text = [string]$item
            $emitted = $false
            if ($render -eq 'iri') {
                # prov:wasDerivedFrom takes an IRI object. A literal or a bare local
                # id is refused and logged; it is not turned into a string literal.
                if ($text -match '^(https?|urn):\S+$') {
                    Add-Triple $m $k ("<" + $text + ">")
                    $emitted = $true
                } else {
                    Add-Repair "dropped" $id $k $text "object is not an absolute IRI; the predicate takes an IRI object"
                    Add-Warning "invalid_iri_object" "concepts[$id].$k value '$text' is not an absolute IRI; no triple emitted" $id
                }
            } elseif ($render -eq 'plain') {
                Add-Triple $m $k (Lit-Plain $text)
                $emitted = $true
            } elseif ($render -eq 'date') {
                Add-Triple $m $k ('"' + (Esc-Literal $text) + '"^^xsd:date')
                $emitted = $true
            } elseif ($render -eq 'concept-iri') {
                Add-Warning "structural_key_in_properties" "concepts[$id].$k is resolved from the edge sets, not the properties block; ignored" $id
            } else {
                Add-Triple $m $k (Lit-Text $text)
                $emitted = $true
            }
            if ($emitted -and $propSpec) {
                $wc = Word-Count $text
                $maxBudget = Get-Prop $propSpec 'max_words'
                if ($null -eq $maxBudget) { $maxBudget = Get-Prop $propSpec 'max_words_per_item' }
                $minBudget = Get-Prop $propSpec 'min_words'
                if ($null -eq $minBudget) { $minBudget = Get-Prop $propSpec 'min_words_per_item' }
                if ($null -ne $maxBudget -and $wc -gt [int]$maxBudget) {
                    Add-Warning "word_budget_exceeded" "concepts[$id].$k is $wc words, spec max $maxBudget" $id
                }
                if ($null -ne $minBudget -and $wc -lt [int]$minBudget) {
                    Add-Warning "word_budget_underflow" "concepts[$id].$k is $wc words, spec min $minBudget" $id
                }
            }
        }
    }

    # Completeness report against the spec. Stage 04 is the hard gate; the
    # exporter names gaps and never pads or rewrites a value.
    # v5: Decision 1B editorial-node exemption removed
    foreach ($p in $specByArray) {
        if ([string](Get-Prop $p 'populated_by') -ne '04-metadata-populator') { continue }
        if ((Get-Prop $p 'in_metadata_block') -eq $false) { continue }
        $card = [string](Get-Prop $p 'cardinality')
        if (-not $card.StartsWith('1')) { continue }
        # v5: no editorialBroaderHarmCategory exemptions
        if ($meta.ContainsKey([string]$p.property) -and -not (Is-Blank $meta[[string]$p.property])) { continue }
        Add-Warning "missing_required_property" "concepts[$id] has no $($p.property) (cardinality $card); stage 04 must supply it" $id
    }

    foreach ($b in (Sort-Natural @($broader[$id]))) { Add-Triple $m "skos:broader" (Get-Iri $b) }
    $children = @($concepts | Where-Object { $broader[[string]$_.id] -contains $id } | ForEach-Object { [string]$_.id })
    foreach ($n in (Sort-Natural $children)) { Add-Triple $m "skos:narrower" (Get-Iri $n) }
    foreach ($r in (Sort-Natural @($survivingRelated[$id]))) { Add-Triple $m "skos:related" (Get-Iri $r) }
    foreach ($r in (Sort-Natural @($closeMatch[$id]))) { Add-Triple $m "skos:closeMatch" (Get-Iri $r) }
    # v5: nodeType / Decision 1B editorial branch removed; do not emit ho:nodeType.

    $justification = [string](Get-Prop $c 'top_concept_justification')
    if (-not (Is-Blank $justification)) {
        Add-Text $m "ho:topConceptJustification" $justification
        $jSpec = $specProps['ho:topConceptJustification']
        if ($jSpec) {
            $jwc = Word-Count $justification
            $maxJ = Get-Prop $jSpec 'max_words'
            $minJ = Get-Prop $jSpec 'min_words'
            if ($null -ne $maxJ -and $jwc -gt [int]$maxJ) {
                Add-Warning "word_budget_exceeded" "concepts[$id].top_concept_justification is $jwc words, spec max $maxJ" $id
            }
            if ($null -ne $minJ -and $jwc -lt [int]$minJ) {
                Add-Warning "word_budget_underflow" "concepts[$id].top_concept_justification is $jwc words, spec min $minJ" $id
            }
        }
    }

    Add-Plain $m "ho:status" $c.status
    if ([string]$c.status -ne "metadata_complete") {
        Add-Warning "concept_not_complete" "concepts[$id].status is '$($c.status)' - the concept is exported, but stage 04 has not declared it complete" $id
    }
    Add-Subject (Get-Iri $id) $m
}

# ---------------------------------------------------------------------------
# Dissent subjects
# ---------------------------------------------------------------------------

foreach ($d in (Sort-Obj-Natural $dissents 'dissent_id')) {
    $id = [string]$d.dissent_id
    $m = New-PredMap
    Add-Triple $m "rdf:type" "ho:Dissent"
    foreach ($cid in (Sort-Natural @(Get-Array $d 'concept_ids'))) {
        if ($conceptById.ContainsKey($cid)) { Add-Triple $m "ho:concernsConcept" (Get-Iri $cid) }
        else { Add-Repair "dropped" $id "ho:concernsConcept" $cid "concept absent from ledger" }
    }
    foreach ($mid in (Sort-Natural @(Get-Array $d 'member_ids'))) {
        if ($memberById.ContainsKey($mid)) { Add-Triple $m "ho:dissentingMember" (Get-Iri $mid) }
        else { Add-Repair "dropped" $id "ho:dissentingMember" $mid "member absent from roster" }
    }
    foreach ($t in @(Get-Array $d 'opposing_traditions')) { Add-Text $m "ho:opposingTradition" $t }
    Add-Text $m "skos:note" $d.summary
    Add-Subject (Get-Iri $id) $m
}

# ---------------------------------------------------------------------------
# Iteration pass subjects
# ---------------------------------------------------------------------------

foreach ($p in ($passes | Sort-Object { [int]$_.pass_number })) {
    $m = New-PredMap
    $id = "pass-" + [string]$p.pass_number
    Add-Triple $m "rdf:type" "ho:IterationPass"
    Add-Triple $m "ho:passNumber" (Lit-Int $p.pass_number)
    if (-not (Is-Blank $p.new_concepts_added)) { Add-Triple $m "ho:newConceptsAdded" (Lit-Int $p.new_concepts_added) }
    if (-not (Is-Blank $p.marginal_yield_pct)) { Add-Triple $m "ho:marginalYieldPct" (Lit-Dec $p.marginal_yield_pct) }
    if (-not (Is-Blank $p.saturation_reached)) { Add-Triple $m "ho:saturationReached" (Lit-Bool $p.saturation_reached) }
    Add-Plain $m "ho:saturationGate" $p.saturation_gate
    Add-Text $m "skos:note" $p.notes
    Add-Subject (Get-Iri $id) $m
}

# ---------------------------------------------------------------------------
# Schema gate
# ---------------------------------------------------------------------------

foreach ($s in $subjects) {
    foreach ($predicate in @($s.map.Keys)) {
        if ($predicate -notmatch $w3c -and -not $hoDeclared.ContainsKey($predicate)) {
            $script:fatal.Add("predicate '$predicate' is not declared in ho-def.ttl and is not W3C-owned")
        }
    }
}

# ---------------------------------------------------------------------------
# Reference gate: every IRI object is a subject in this export
# ---------------------------------------------------------------------------

$subjectIris = @{}
foreach ($s in $subjects) { $subjectIris[$s.iri] = $true }
foreach ($s in $subjects) {
    foreach ($predicate in @($s.map.Keys)) {
        foreach ($o in @($s.map[$predicate])) {
            if ($o.StartsWith("hovoc:")) {
                if (-not $subjectIris.ContainsKey($o)) {
                    $script:fatal.Add("reference gate: $($s.iri) $predicate $o has no subject")
                }
            }
        }
    }
}

# ---------------------------------------------------------------------------
# Serialise
# ---------------------------------------------------------------------------

$ttl.Append("# SKOS export produced by 05-exporter") | Out-Null
$ttl.Append("`n# Source ledger: ") | Out-Null
$ttl.Append((Split-Path -Leaf $LedgerPath)) | Out-Null
$ttl.Append("`n# Schema: " + $schemaRef) | Out-Null
$ttl.Append("`n# Deterministic: subject order, predicate order and literal form are fixed; no clock, no randomness.") | Out-Null
$ttl.Append("`n") | Out-Null
$ttl.Append("`n# PROVISIONAL: the ho: and hovoc: namespaces are unregistered at w3id.org and do not dereference (D16, parked).") | Out-Null
$ttl.Append("`n@prefix ho:      <" + $SchemaBaseIri + "#> .") | Out-Null
$ttl.Append("`n@prefix hovoc:   <" + $schemeIri + "> .") | Out-Null
$ttl.Append("`n@prefix skos:    <http://www.w3.org/2004/02/skos/core#> .") | Out-Null
$ttl.Append("`n@prefix dcterms: <http://purl.org/dc/terms/> .") | Out-Null
$ttl.Append("`n@prefix prov:    <http://www.w3.org/ns/prov#> .") | Out-Null
$ttl.Append("`n@prefix owl:     <http://www.w3.org/2002/07/owl#> .") | Out-Null
$ttl.Append("`n@prefix rdf:     <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .") | Out-Null
$ttl.Append("`n@prefix rdfs:    <http://www.w3.org/2000/01/rdf-schema#> .") | Out-Null
$ttl.Append("`n@prefix xsd:     <http://www.w3.org/2001/XMLSchema#> .") | Out-Null
$ttl.Append("`n") | Out-Null

foreach ($s in $subjects) {
    $ttl.Append("`n") | Out-Null
    $predicates = @($s.map.Keys | Sort-Object { Get-PredicateRank $_ }, { $_ })
    $lastPredicate = $predicates[-1]
    foreach ($predicate in $predicates) {
        $objects = @($s.map[$predicate])
        $line = if ($predicate -eq $predicates[0]) { $s.iri + " " + $predicate + " " } else { "    " + $predicate + " " }
        $line = $line + ($objects -join " , ")
        if ($predicate -ne $lastPredicate) { $line = $line + " ;" } else { $line = $line + " ." }
        $ttl.Append($line) | Out-Null
        $ttl.Append("`n") | Out-Null

        $tripleCount += $objects.Count
        if (-not $byPredicate.ContainsKey($predicate)) { $byPredicate[$predicate] = 0 }
        $byPredicate[$predicate] += $objects.Count
    }
}

# ---------------------------------------------------------------------------
# Shape check (warn only)
# ---------------------------------------------------------------------------

$topConcepts = @($concepts | Where-Object { @($broader[[string]$_.id]).Count -eq 0 })
$depthMemo = @{}
function Get-Depth {
    param([string]$id, $path)
    if ($depthMemo.ContainsKey($id)) { return $depthMemo[$id] }
    $parents = @($broader[$id])
    if ($parents.Count -eq 0) { $depthMemo[$id] = 1; return 1 }
    $max = 0
    foreach ($p in $parents) {
        if ($path -contains $p) { continue }
        $d = Get-Depth $p ($path + $p)
        if ($d -gt $max) { $max = $d }
    }
    $depthMemo[$id] = $max + 1
    return $depthMemo[$id]
}
$depthHistogram = @{}
foreach ($c in $concepts) {
    $d = Get-Depth ([string]$c.id) @([string]$c.id)
    if (-not $depthHistogram.ContainsKey($d)) { $depthHistogram[$d] = 0 }
    $depthHistogram[$d] = $depthHistogram[$d] + 1
}
$depthHistogramOrdered = [ordered]@{}
foreach ($d in @($depthHistogram.Keys | Sort-Object)) { $depthHistogramOrdered[[string]$d] = $depthHistogram[$d] }
$childCounts = @{}
foreach ($c in $concepts) { foreach ($p in @($broader[[string]$c.id])) { if (-not $childCounts.ContainsKey($p)) { $childCounts[$p] = 0 }; $childCounts[$p] = $childCounts[$p] + 1 } }
$singleChild = @($childCounts.Keys | Where-Object { $childCounts[$_] -eq 1 })
$shape = [ordered]@{
    concept_count = $concepts.Count
    top_concept_count = $topConcepts.Count
    top_concepts = @($topConcepts | ForEach-Object { [string]$_.id })
    depth_histogram = $depthHistogramOrdered
    single_child_parents = $singleChild
}

# ---------------------------------------------------------------------------
# Gate results
# ---------------------------------------------------------------------------

$preconditionErrors = @($fatal | Where-Object { $_ -like "precondition:*" })
if ($preconditionErrors.Count -eq 0) { $gateResults.precondition = "pass" } else { $gateResults.precondition = "fail" }
if ($coverageErrors.Count -gt 0) { $gateResults.coverage = "fail" } else { $gateResults.coverage = "pass" }
$schemaFail = $fatal | Where-Object { $_ -like "predicate '*" }
$referenceFail = $fatal | Where-Object { $_ -like "reference gate:*" }
if ($schemaFail) { $gateResults.schema = "fail" } else { $gateResults.schema = "pass" }
if ($referenceFail) { $gateResults.reference = "fail" } else { $gateResults.reference = "pass" }

$fidelityFail = @($fatal | Where-Object { $_ -match '^roster\[' }) + @($fidelityErrors)
if ($fidelityFail.Count -gt 0) { $gateResults.fidelity = "fail" } else { $gateResults.fidelity = "pass" }

$failedGate = $null
foreach ($k in $gateResults.Keys) { if ($gateResults[$k] -eq "fail") { $failedGate = $k; break } }
if ($null -eq $failedGate -and $fatal.Count -gt 0) { $failedGate = "fatal" }

# ---------------------------------------------------------------------------
# Roster render
# ---------------------------------------------------------------------------

$roster = New-Object System.Text.StringBuilder
$roster.Append("# Roster - " + $runId + "`n") | Out-Null
$roster.Append("`nTranscription of ledger.roster. No summary, no excerpt.`n") | Out-Null

foreach ($mb in (Sort-Obj-Natural $members 'id')) {
    $id = [string]$mb.id
    $roster.Append("`n## " + $id + " - " + $mb.historical_figure + "`n") | Out-Null
    $roster.Append("`nTradition: " + $mb.tradition + "`n") | Out-Null
    $roster.Append("`nArchetype: " + $mb.archetype + "`n") | Out-Null
    $centroid = Get-Prop $mb 'centroid_note'
    if (-not (Is-Blank $centroid)) {
        $roster.Append("`nCentroid note: " + [string]$centroid + "`n") | Out-Null
    }
    if (@($clashes[$id]).Count -gt 0) {
        $roster.Append("`nClashes with: " + ((Sort-Natural @($clashes[$id])) -join ", ") + "`n") | Out-Null
    }
    $produced = @($concepts | Where-Object { [string]$_.author_figure -eq [string]$mb.historical_figure } | ForEach-Object { [string]$_.id })
    $roster.Append("`nProduced concepts: " + $(if ($produced.Count -gt 0) { (Sort-Natural $produced) -join ", " } else { "none" }) + "`n") | Out-Null
    $dims = Get-Prop $mb 'dimensions'
    if ($null -eq $dims) {
        $roster.Append("`n### Dimensions`n`nMISSING - roster[$id].dimensions is absent from the ledger; nothing was transcribed.`n") | Out-Null
        continue
    }
    foreach ($pair in @(
            @('Core Perspective', (Get-Prop $dims 'core_perspective')),
            @('Mental Models', (Get-Prop $dims 'mental_models')),
            @('Communication Style', (Get-Prop $dims 'communication_style')),
            @('Rules of Engagement', (Get-Prop $dims 'rules_of_engagement')),
            @('Blind Spots and Council Friction', (Get-Prop $dims 'blind_spots_and_friction')))) {
        $roster.Append("`n### " + $pair[0] + "`n`n") | Out-Null
        $roster.Append(([string]$pair[1])) | Out-Null
        $roster.Append("`n") | Out-Null
    }
}

# ---------------------------------------------------------------------------
# Write
# ---------------------------------------------------------------------------

$ttlPath = Join-Path $OutDir ($runId + ".ttl")
$reportPath = Join-Path $OutDir ($runId + ".export-report.json")
$rosterPath = Join-Path $OutDir ($runId + ".roster.md")

$status = if ($null -eq $failedGate) { "written" } else { "failed" }

if ($status -eq "written") {
    foreach ($target in @($ttlPath, $rosterPath)) {
        if ((Test-Path -LiteralPath $target) -and -not $Force) {
            Write-Output ("05-exporter - refusing to overwrite " + $target + "; re-run with -Force to replace it. Nothing was written.")
            exit 2
        }
    }
}

$report = [ordered]@{
    status = $status
    exporter = "05-exporter"
    run_id = $runId
    ledger = (Split-Path -Leaf $LedgerPath)
    schema = $schemaRef
    gates = $gateResults
    failing_gate = $failedGate
    counts = [ordered]@{
        subjects = $subjects.Count
        concepts = $concepts.Count
        roster_members = $members.Count
        raw_inventory = $inventory.Count
        dissents = $dissents.Count
        iteration_passes = $passes.Count
        triples = $tripleCount
    }
    triples_by_predicate = $byPredicate
    shape = $shape
    repairs = $repairs.ToArray()
    warnings = $warnings.ToArray()
    errors = $fatal.ToArray()
    identity_errors = @($identityErrors)
    fidelity_errors = $fidelityErrors.ToArray()
    coverage_errors = $coverageErrors.ToArray()
    outputs = $(if ($status -eq "written") { @((Split-Path -Leaf $ttlPath), (Split-Path -Leaf $reportPath), (Split-Path -Leaf $rosterPath)) } else { @((Split-Path -Leaf $reportPath)) })
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($reportPath, ($report | ConvertTo-Json -Depth 8), $utf8NoBom)

if ($status -eq "written") {
    [System.IO.File]::WriteAllText($ttlPath, $ttl.ToString(), $utf8NoBom)
    [System.IO.File]::WriteAllText($rosterPath, $roster.ToString(), $utf8NoBom)
    Write-Output ("05-exporter - " + $tripleCount + " triples, " + $concepts.Count + " concepts, " + $repairs.Count + " repairs, " + $warnings.Count + " warnings, status written")
    exit 0
} else {
    Write-Output ("05-exporter - status failed at gate '" + $failedGate + "'; no TTL written. Report: " + $reportPath)
    foreach ($e in $fatal) { Write-Output ("  fatal: " + $e) }
    foreach ($e in $coverageErrors) { Write-Output ("  coverage: " + $e) }
    foreach ($e in $fidelityErrors) { Write-Output ("  fidelity: " + $e) }
    exit 1
}
