$ErrorActionPreference='Stop'
$p='copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261210-01.ledger.json'
$j=Get-Content -Raw -LiteralPath $p | ConvertFrom-Json
$created='2026-12-10'
foreach($c in @($j.concepts)){
  $id=$c.id
  $m = [ordered]@{}
  $m['skos:prefLabel'] = $c.prefLabel
  $m['skos:altLabel'] = @()
  $m['skos:broader'] = @($c.broader_ids)
  $m['skos:narrower'] = @($c.narrower_ids)
  $m['skos:related'] = @($c.related_ids)
  $m['dcterms:created'] = $created
  $m['dcterms:contributor'] = @($c.author_figure, 'HOVOC Pipeline v4 (stages 01-04)')
  $m['ho:tradition'] = $c.tradition
  $m['ho:archetype'] = $c.archetype
  $m['dcterms:source'] = @($c.source_text)
  $m['ho:ontologyHistoryNote'] = "Enumerated in v4 ancient-council run (20261210-01); $($c.debate_origin). Status enumerated_unmerged; metadata populated in stage 04."
  $m['ho:traditionHistoryNote'] = "Grounded in $($c.tradition) as articulated by $($c.author_figure); source anchor: $($c.source_text)."
  $c.metadata_15 = [pscustomobject]$m
}
$j | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $p -Encoding UTF8
'base' 
