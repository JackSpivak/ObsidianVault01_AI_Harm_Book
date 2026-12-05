---
type: research
status: seed
tags:
  - AI-incidents
  - incident-database
  - AIAAIC
  - AIID
  - OECD-AIM
aliases:
  - AI incident repositories compared
  - AIID vs OECD AIM vs AIAAIC
created: 2026-12-05
source_author: "[inferred] Unconfirmed — text pasted by the author; original author or model unknown"
source_title: AIID and OECD AIM compared with the AIAAIC Repository
source_date: 2026-12-05
source_url:
verified: false
---

# AIID and OECD AIM — Comparison with the AIAAIC Repository

## Summary

The note records a pasted comparison of the three main global repositories of real-world AI harm: the AIAAIC Repository, the AI Incident Database (AIID) and the OECD AI Incidents and Hazards Monitor (AIM). They differ on focus (transparency controversies vs safety and fairness failures vs policy trends and hazards), on curation method (manual research vs crowdsourced submissions with human editors vs automated scraping and LLM classification), on scale (~1,500 vs ~1,700 vs ~19,000 records) and on access (live spreadsheet and exports vs GraphQL API and snapshots vs an interactive dashboard). None of the figures or claims has been checked yet.

## Original wording (verbatim)

> The AI Incident Database (AIID) and the OECD AI Incidents and Hazards Monitor (AIM) are the two other major global repositories tracking real-world AI harms, though they operate very differently from AIAAIC. [1]AI Incident Database (AIID)Modeled after aviation crash databases, the AI Incident Database is an open-source, community-curated catalog maintained by the Responsible AI Collaborative. It indexes real-world harms and "near misses" to help developers and researchers prevent repeated failures. [1, 2]Curation method. Relies on public submissions and human editors who group multiple news reports into single, verified "Incident IDs" and tag them using academic risk taxonomies (like CSET and MIT).Licensing. The codebase is licensed under Apache 2.0, while the dataset snapshots are openly accessible for research and governance.Access. Served via a searchable web app, a public GraphQL API, and downloadable MongoDB/CSV snapshots. [1, 2, 3, 4, 5, 6]OECD AI Incidents and Hazards Monitor (AIM)Managed by the Organisation for Economic Co-operation and Development (OECD), OECD.AI AIM is an automated, real-time media monitoring platform built to give policymakers an evidence base for AI regulation. [1, 2, 3]Curation method. Uses automated pipelines (via Event Registry and large language models) to scan over 150,000 global news articles daily. It clusters articles and classifies them into actual "incidents" (harm occurred) or "hazards" (plausible future harm). [1, 2]Licensing. Governed by standard OECD terms of use, allowing non-commercial research and policy analysis with attribution.Access. Served primarily as an interactive web dashboard and analytical search engine where users can filter trends by country, industry, and harm type. [1, 2, 3]How all three compareFeatureAIAAIC RepositoryAI Incident Database (AIID)OECD.AI AIMPrimary FocusAI, algorithmic, and automation controversies & transparencySafety, fairness, and technical failures ("near misses" included)Global policy trends, real-time media discourse, and hazardsCurationManual research & journalism-style summariesCrowdsourced submissions + human editorial reviewAutomated news scraping + LLM classificationScale~1,500+ curated cases~1,700+ curated incidents (multiple reports per incident)~19,000+ automated event clustersData AccessWeb browser, Live Google Sheet, CSV/XLSX exportsWeb browser, GraphQL API, downloadable snapshotsInteractive web dashboard & search portalIf you're deciding which database to use, let me know:Your primary goal (academic research, compliance/risk mapping, or automated monitoring)Whether you need programmatic API access or clean, human-verified dataI can help you pick the right source or show you how to query it.

- **Attribution:** [inferred] Unconfirmed. The text was pasted by the author into an Obsidian Copilot session on 2026-12-05 without stating who wrote it. It reads as an AI assistant answer; the model and version are not recorded.
- **Source:** Obsidian Copilot session, 2026-12-05 (chat; transcript not yet saved to the vault).
- **External references:** The pasted text carries citation markers `[1]`–`[6]` but the matching source list was not included, so the underlying references are unresolved. The organisations named are the Responsible AI Collaborative (AIID), the OECD (AIM) and AIAAIC; the taxonomies named are CSET and the MIT AI Risk Repository. No source list has been verified.

## Repositories (links checked 2026-12-05)

- **AIAAIC Repository:** [aiaaic.org/aiaaic-repository](https://www.aiaaic.org/aiaaic-repository) — confirmed live; the page lists entries into the AIAAIC22xx range and describes itself as "the independent, grassroots public interest collection of incidents and ethical controversies caused by and associated with AI, algorithms, and automation".
- **AI Incident Database (AIID):** [incidentdatabase.ai](https://incidentdatabase.ai/) — confirmed live; incident pages are at `incidentdatabase.ai/cite/<id>/` and the search app at `incidentdatabase.ai/apps/discover`.
- **OECD AI Incidents and Hazards Monitor (AIM):** [oecd.ai/en/incidents](https://oecd.ai/en/incidents) — confirmed live; the page titles itself "AIM: AI Incidents and Hazards Monitor" and carries a disclaimer that its content does not represent official OECD or member-country views. Its methodology is described at [oecd.ai/en/incidents-methodology](https://oecd.ai/en/incidents-methodology).

## Key facts (all unverified)

- **AIID:** open-source, community-curated; Apache 2.0 code; dataset snapshots; web app, GraphQL API, MongoDB/CSV snapshots.
- **OECD.AI AIM:** automated media monitoring via Event Registry and LLMs; over 150,000 articles a day; splits records into "incidents" (harm occurred) and "hazards" (plausible future harm); OECD terms of use.
- **AIAAIC:** manually researched, journalism-style summaries; ~1,500+ cases; browser, live Google Sheet, CSV/XLSX.
- **Comparison axes used:** primary focus, curation method, scale, data access.

## Verification to do

- Recover the six original sources behind the `[1]`–`[6]` markers.
- Check the three scale figures against the live databases; automated cluster counts move daily.
- Check the AIID licensing and API claims against its current documentation.
- Check whether the OECD monitor's legal terms still read as described.

## My interpretation

The comparison is useful for the book less as a ranking than as a contrast in how harm becomes a record: manual editorial curation (AIAAIC), crowdsourced review (AIID) and machine classification (AIM) each decide differently what counts as an incident, and each bakes that decision into its schema and scale.

## How it could be used in the book

- A short passage on where real-world AI harm evidence actually lives, and what each repository's curation method lets it see and miss.
- Background for the incident-database interoperability and licensing points in the ontology's vocabulary-reuse note.

## Related

- [[HO-III.b Reusing Expert Domain Vocabularies]]
- [[design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis]]
