---
epoch: 1796455894449
mode: agent
backendId: opencode
sessionId: "ses_dbae4f080ffe692NpoGgyvXnzC"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "AIID vs OECD AIM"
usage: '{"usedTokens":38450,"contextWindow":200000,"updatedAt":1796456130269}'
---

**user**: please create a markdown research note to capture the following verbatim

The AI Incident Database (AIID) and the OECD AI Incidents and Hazards Monitor (AIM) are the two other major global repositories tracking real-world AI harms, though they operate very differently from AIAAIC. [1]AI Incident Database (AIID)Modeled after aviation crash databases, the AI Incident Database is an open-source, community-curated catalog maintained by the Responsible AI Collaborative. It indexes real-world harms and "near misses" to help developers and researchers prevent repeated failures. [1, 2]Curation method. Relies on public submissions and human editors who group multiple news reports into single, verified "Incident IDs" and tag them using academic risk taxonomies (like CSET and MIT).Licensing. The codebase is licensed under Apache 2.0, while the dataset snapshots are openly accessible for research and governance.Access. Served via a searchable web app, a public GraphQL API, and downloadable MongoDB/CSV snapshots. [1, 2, 3, 4, 5, 6]OECD AI Incidents and Hazards Monitor (AIM)Managed by the Organisation for Economic Co-operation and Development (OECD), OECD.AI AIM is an automated, real-time media monitoring platform built to give policymakers an evidence base for AI regulation. [1, 2, 3]Curation method. Uses automated pipelines (via Event Registry and large language models) to scan over 150,000 global news articles daily. It clusters articles and classifies them into actual "incidents" (harm occurred) or "hazards" (plausible future harm). [1, 2]Licensing. Governed by standard OECD terms of use, allowing non-commercial research and policy analysis with attribution.Access. Served primarily as an interactive web dashboard and analytical search engine where users can filter trends by country, industry, and harm type. [1, 2, 3]How all three compareFeatureAIAAIC RepositoryAI Incident Database (AIID)OECD.AI AIMPrimary FocusAI, algorithmic, and automation controversies & transparencySafety, fairness, and technical failures ("near misses" included)Global policy trends, real-time media discourse, and hazardsCurationManual research & journalism-style summariesCrowdsourced submissions + human editorial reviewAutomated news scraping + LLM classificationScale~1,500+ curated cases~1,700+ curated incidents (multiple reports per incident)~19,000+ automated event clustersData AccessWeb browser, Live Google Sheet, CSV/XLSX exportsWeb browser, GraphQL API, downloadable snapshotsInteractive web dashboard & search portalIf you're deciding which database to use, let me know:Your primary goal (academic research, compliance/risk mapping, or automated monitoring)Whether you need programmatic API access or clean, human-verified dataI can help you pick the right source or show you how to query it.
[Timestamp: 2026/12/05 00:31:34]

**ai**: I'll check the vault's existing structure and any related notes first.Created the note:

- `04_Resources/Research/AI Incident Databases/AIID and OECD AIM - Comparison with AIAAIC.md`

It follows the vault's research-note template and the verbatim-capture rule: a Summary in my own words, then the pasted text reproduced exactly (including the run-together headings and the flattened comparison table), then attribution, source and external references, plus a short "Verification to do" list and Related links to [[HO-III.b Reusing Expert Domain Vocabularies]] and the structured-inquiry design note.

Two provenance gaps, per the vault rules I didn't want to guess:

1. **Who wrote the pasted text?** It reads like an AI assistant answer (with `[1]`–`[6]` markers), but you didn't say which. I've marked attribution `[inferred] Unconfirmed` — tell me the model and version and I'll record it properly.
2. **The source list behind `[1]`–`[6]` wasn't included**, so those citations dangle. If you have the links, I'll add them; otherwise the note stays `verified: false`.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","glob (search)","read (read): CLAUDE.md","read (read): 00_Admin_and_Decisions/Templates/Research Source.md","read (read): 04_Resources/Research/Corpus Governance/CG-001 Corpus Vigilance Under Narrow-Task Execution.md","read (read): 00_Admin_and_Decisions/FileClasses/Idea.md","write (edit): 04_Resources/Research/AI Incident Databases/AIID and OECD AIM - Comparison with AIAAIC.md"]} -->
[Timestamp: 2026/12/05 00:31:34]

**user**: please add weblinks to the individual incident repositories.  do websearch to confirm
[Timestamp: 2026/12/05 00:35:02]

**ai**: Added a **Repositories (links checked 2026-12-05)** section to `04_Resources/Research/AI Incident Databases/AIID and OECD AIM - Comparison with AIAAIC.md`, with each link verified live by web search:

| Repository | Link | What the page confirmed |
|---|---|---|
| AIAAIC Repository | https://www.aiaaic.org/aiaaic-repository | Live; running entries in the AIAAIC22xx range; self-describes as the grassroots public-interest collection of AI/algorithmic/automation incidents and controversies |
| AI Incident Database (AIID) | https://incidentdatabase.ai/ | Live; incident pages at `/cite/<id>/`, search app at `/apps/discover` |
| OECD AI Incidents and Hazards Monitor (AIM) | https://oecd.ai/en/incidents | Live, titled "AIM: AI Incidents and Hazards Monitor"; methodology at https://oecd.ai/en/incidents-methodology |

One thing worth knowing for the book: the OECD page itself disclaims that what it displays "should not be reported as representing the official views of the OECD or of its member countries" — a nuance the pasted comparison doesn't mention. I recorded it.

Still outstanding: the `[1]`–`[6]` citation markers behind the pasted text remain unresolved, so the note stays `verified: false`. The scale figures (~1,500 / ~1,700 / ~19,000) also remain unchecked — happy to spot-check those against the live sites if useful.
<!-- copilot-message {"tools":["websearch (other)","edit (edit): 04_Resources/Research/AI Incident Databases/AIID and OECD AIM - Comparison with AIAAIC.md"]} -->
[Timestamp: 2026/12/05 00:35:02]