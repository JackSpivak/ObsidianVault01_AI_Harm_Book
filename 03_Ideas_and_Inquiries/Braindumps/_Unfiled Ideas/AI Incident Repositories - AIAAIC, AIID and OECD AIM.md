---
fileClass: Idea
type: idea
status: seed
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
tags:
  - ontology/evidence
  - ai-harms
  - incident-database
aliases:
  - AIID
  - OECD AI Incidents and Hazards Monitor
  - AIAAIC repository comparison
created: 2026-12-06
---

# AI Incident Repositories - AIAAIC, AIID and OECD AIM

## Why this is distinct
- Compares three global AI harm/incident repositories (AIAAIC, AI Incident Database, OECD AI Incidents and Hazards Monitor) by curation method, licensing, access, and scale. The comparison is about where real-world harm evidence comes from, not about the harms themselves.

## Anticipated direction
- Decide which repository (or combination) to use as an evidence base for the book/ontology work (case grounding, risk mapping, or monitoring). Selection criteria from the source: primary goal (academic research, compliance/risk mapping, or automated monitoring) and need for programmatic API access vs clean, human-verified data.
- > [!todo] needs author review — confirm whether this belongs as ontology evidence infrastructure, method/resource, or book research.

## Conceptual territory
- Real-world AI harm incident evidence; case corpora and monitoring. Relates to how the harm ontology is grounded in reported incidents and hazards.

## Summary
- **AI Incident Database (AIID):** Open-source, community-curated catalog (Responsible AI Collaborative), modeled after aviation crash databases. Public submissions + human editors group reports into verified "Incident IDs" and tag with academic risk taxonomies (e.g., CSET, MIT). Code Apache 2.0; dataset snapshots openly accessible. Access: web app, public GraphQL API, downloadable MongoDB/CSV snapshots. ~1,700+ curated incidents.
- **OECD AI Incidents and Hazards Monitor (AIM):** OECD-managed automated real-time media monitoring for policymakers. Scans 150,000+ global news articles daily (Event Registry + LLMs), clusters into "incidents" (harm occurred) or "hazards" (plausible future harm). OECD terms of use (non-commercial research/policy analysis with attribution). Access: interactive web dashboard/search portal. ~19,000+ automated event clusters.
- **AIAAIC Repository:** Manual research/journalism-style summaries of AI, algorithmic, and automation controversies/transparency. ~1,500+ curated cases. Access: web, live Google Sheet, CSV/XLSX exports.
- Selection question (from source): pick by primary goal (academic research, compliance/risk mapping, or automated monitoring) and by need for programmatic API access vs clean, human-verified data.

## Original wording
> "The AI Incident Database (AIID) and the **OECD AI Incidents and Hazards Monitor (AIM)** are the two other major global repositories tracking real-world AI harms, though they operate very differently from AIAAIC. ... AI Incident Database (AIID) ... OECD AI Incidents and Hazards Monitor (AIM) ... How all three compare ... If you're deciding which database to use, let me know: Your **primary goal** (academic research, compliance/risk mapping, or automated monitoring); Whether you need **programmatic API access** or **clean, human-verified data**"
- **Attribution:** source note (author/assistant-generated comparison; attribution not specified in source)
- **Source:** Vault note [[Classical Philosopher Conversation]] (`Classical Philosopher Conversation.md`), 2026-12-06. Unwatermarked note (no timestamps); harvested whole file.
- **External references:**
  - [AI Incident Database](https://incidentdatabase.ai/)
  - [OECD.AI AIM](https://oecd.ai/en/incidents)
  - [AIID (OECD catalogue)](https://oecd.ai/en/catalogue/tools/ai-incident-database)
  - [OECD AIM methodology](https://oecd.ai/en/incidents-methodology)

## Real-world examples
- > [!todo] needs author review — add concrete cases drawn from each repository if used.

## Why it matters to the book
- > [!todo] needs author review — potential evidence base for grounding harm cases and validating the harm ontology against reported incidents/hazards.

## Open questions
- Which repository best fits the book/ontology use case (research grounding, risk mapping, or monitoring)?
- Is API access needed, or are curated/verified cases more important?
- How should AIAAIC's controversy/transparency focus complement AIID's safety/near-miss focus and OECD AIM's hazard/incident split?
- What licensing/attribution constraints apply to reuse in the book?

## Related
- 

## Confirmation
- **Kind:** ontology (proposed by harvester; provisional)
- **kind_status:** provisional (confirmed by the author only)
- **Source:** (per-note | classify table CT-<date>-<n>, with the row number when a table)
- **Author's words:** "<exact words the author typed to confirm, in quotation marks>"
- **Date confirmed:** <YYYY-MM-DD>
