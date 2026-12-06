The AI Incident Database (AIID) and the **OECD AI Incidents and Hazards Monitor (AIM)** are the two other major global repositories tracking real-world AI harms, though they operate very differently from AIAAIC. \[[1](https://ojs.aaai.org/index.php/AAAI/article/view/35163/37318)\]

AI Incident Database (AIID)

Modeled after aviation crash databases, the [AI Incident Database](https://incidentdatabase.ai/) is an open-source, community-curated catalog maintained by the Responsible AI Collaborative. It indexes real-world harms and "near misses" to help developers and researchers prevent repeated failures. \[[1](https://oecd.ai/en/catalogue/tools/ai-incident-database), [2](https://incidentdatabase.ai/)\]

* **Curation method.** Relies on public submissions and human editors who group multiple news reports into single, verified "Incident IDs" and tag them using academic risk taxonomies (like CSET and MIT).  
* **Licensing.** The codebase is licensed under **Apache 2.0**, while the dataset snapshots are openly accessible for research and governance.  
* **Access.** Served via a searchable web app, a public **GraphQL API**, and downloadable MongoDB/CSV snapshots. \[[1](https://incidentdatabase.ai/editors-guide/), [2](https://ojs.aaai.org/index.php/AAAI/article/view/35163/37318), [3](https://incidentdatabase.ai/), [4](https://arxiv.org/abs/2409.16425), [5](https://oecd.ai/en/catalogue/tools/ai-incident-database), [6](https://trustible.ai/applying-aiid-data-to-governance-workflows/)\]

OECD AI Incidents and Hazards Monitor (AIM)

Managed by the Organisation for Economic Co-operation and Development (OECD), [OECD.AI AIM](https://oecd.ai/en/incidents) is an automated, real-time media monitoring platform built to give policymakers an evidence base for AI regulation. \[[1](https://oecd.ai/en/incidents), [2](https://oecd.ai/en/incidents-methodology), [3](https://oecd.ai/en/incidents?search_terms=%5B%5D&and_condition=false&from_date=2026-09-16&to_date=2026-10-16&properties_config=%7B%22principles%22%3A%5B%5D%2C%22industries%22%3A%5B%5D%2C%22harm_types%22%3A%5B%5D%2C%22harm_levels%22%3A%5B%5D%2C%22harmed_entities%22%3A%5B%5D%2C%22business_functions%22%3A%5B%5D%2C%22ai_tasks%22%3A%5B%5D%2C%22autonomy_levels%22%3A%5B%5D%2C%22languages%22%3A%5B%5D%7D&order_by=date&num_results=20)\]

* **Curation method.** Uses automated pipelines (via Event Registry and large language models) to scan over 150,000 global news articles daily. It clusters articles and classifies them into actual "incidents" (harm occurred) or "hazards" (plausible future harm). \[[1](https://oecd.ai/en/incidents-methodology), [2](https://www.oecd.org/content/dam/oecd/en/publications/reports/2026/02/trends-in-ai-incidents-and-hazards-reported-by-the-media_7c824ca9/4f5ff43c-en.pdf)\]  
* **Licensing.** Governed by standard OECD terms of use, allowing non-commercial research and policy analysis with attribution.  
* **Access.** Served primarily as an interactive web dashboard and analytical search engine where users can filter trends by country, industry, and harm type. \[[1](https://www.youtube.com/watch?v=RtpxF4sPlzs&t=56), [2](https://www.youtube.com/watch?v=8bZVvUi1nQE&t=20), [3](https://oecd.ai/en/incidents-methodology)\]

How all three compare

| Feature | AIAAIC Repository | AI Incident Database (AIID) | OECD.AI AIM |
| ----- | ----- | ----- | ----- |
| **Primary Focus** | AI, algorithmic, and automation controversies & transparency | Safety, fairness, and technical failures ("near misses" included) | Global policy trends, real-time media discourse, and hazards |
| **Curation** | Manual research & journalism-style summaries | Crowdsourced submissions \+ human editorial review | Automated news scraping \+ LLM classification |
| **Scale** | \~1,500+ curated cases | \~1,700+ curated incidents (multiple reports per incident) | \~19,000+ automated event clusters |
| **Data Access** | Web browser, Live Google Sheet, CSV/XLSX exports | Web browser, GraphQL API, downloadable snapshots | Interactive web dashboard & search portal |

If you're deciding which database to use, let me know:

* Your **primary goal** (academic research, compliance/risk mapping, or automated monitoring)  
* Whether you need **programmatic API access** or **clean, human-verified data**

I can help you pick the right source or show you how to query it.

