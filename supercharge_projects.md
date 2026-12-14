# Supercharge — Project Portfolio (Data & AI Engineering)

*Reference document compiled from project repositories. Used as source material for the
Supercharge experience section of the CV.*

---

## Overview & Cross-Project Technology Map

During the Supercharge tenure (Nov 2023 – Present) the work spanned **8 production / pilot
projects** across multiple industries (gig marketplace, energy trading, dental SaaS, airline
catering, internal finance & people analytics, healthcare, and commercial property insurance). The dominant modern data stack
was **Dagster + dbt + BigQuery on GCP**, complemented by **dlt** for ingestion, **LangChain /
LangGraph** for agentic AI, and **Azure** (Functions, Logic Apps, SQL, Power Platform) for the
Microsoft-centric engagements. The latest engagement (Avalon) moved the same dbt-centred approach
onto a **Databricks lakehouse** (Unity Catalog, Lakeflow Jobs, bundles) on Azure.

| Project | Domain | Cloud | Warehouse | Orchestration | Transform | Ingestion | Serving / BI | AI |
|---|---|---|---|---|---|---|---|---|
| **AgeIn** | Gig/task marketplace | GCP | PostgreSQL DWH + BigQuery (GA4) | Dagster (Cloud) | dbt 1.7 | Custom config-driven framework | dbt docs / KPI marts | GA4 predictive fields |
| **BritNed** | Energy interconnector / trading | GCP | BigQuery | Dagster on **GKE** | dbt | **dlt** | **Looker (LookML)** | MCP-assisted dev |
| **FFD** | Dental SaaS / marketing | GCP | BigQuery | Dagster (Cloud) | dbt | Custom (HubSpot, GA4, Ads, Sheets) | **Power BI** | ChatGPT/Perplexity enrichment |
| **Gate Retail** | Airline catering / retail ops | Azure | Azure SQL Server | **Logic Apps** | T-SQL stored procs | Azure Functions (Excel/PDF/CSV) | Power BI | — |
| **AI Data Analyst** | Finance self-service analytics | GCP | BigQuery | LangGraph agent loop | dbt (semantic layer) | Offline embedding pipeline | **Slack** + REST API | **LangChain/LangGraph, pgvector RAG, Langfuse** |
| **SC Finance** | Internal finance & people analytics | GCP | BigQuery | Dagster (Cloud) | 87 hand-rolled BigQuery SQL models | Custom (Jira, Tempo, Sheets/Drive) | BI / dashboards | **OpenAI** survey summarization |
| **Siili / HUS** | Healthcare contact-center | Azure / Power Platform | Dataverse | Power Platform Dataflows | Power Fx / Dataflows | Excel → Dataverse | Power Apps Canvas | AI-assisted dev |
| **Avalon** | Commercial property insurance | Azure | **Databricks** (Unity Catalog, Delta) | **Lakeflow Jobs** (Declarative Automation Bundle) | dbt 1.12 (dbt-databricks) | PySpark JDBC mirror of a versioned Postgres contract | **Power BI** (Direct Lake via Fabric) | Claude Code skills (gap analysis) |

**Consolidated tooling, practices & methodologies observed across projects:**

- **Orchestration:** Dagster (software-defined assets, jobs, schedules, sensors, retry policies
  with exponential backoff + jitter), Dagster Cloud & self-hosted on GKE; Azure Logic Apps;
  Databricks Lakeflow Jobs deployed as Declarative Automation Bundles (formerly Asset Bundles).
- **Transformation:** dbt (core, bigquery, postgres) with layered medallion modeling, incremental
  `merge`/`insert_overwrite` materializations, surrogate keys, `dbt_utils`/`dbt_date`, schema
  tests, `persist_docs`, custom `DagsterDbtTranslator`; dbt unit tests and enforced model
  contracts (dbt-databricks); hand-rolled SQL modeling where dbt absent.
- **Ingestion:** dlt (dltHub) declarative EL, custom incremental API frameworks (parent/child ID
  diffing, watermarking), REST API integration (HubSpot, Jira, Tempo, Salesforce, Zendesk, JAO,
  Empire, Google Ads, Google Sheets/Drive), unstructured document parsing (PDF/Excel).
- **Cloud:** GCP (BigQuery, Cloud Run, Cloud Build, Artifact Registry, Secret Manager, Cloud SQL,
  GCS, Data Transfer Service, GKE, VPC-SC), Azure (Functions, Logic Apps, SQL DB, Blob, Power
  Platform / Dataverse, Cosmos DB, Data Factory, Databricks, Fabric).
- **AI / LLM engineering:** LangChain 1.x + LangGraph agents, agentic text-to-SQL, pgvector RAG
  (HNSW/halfvec, OpenAI `text-embedding-3-large`), Langfuse observability (tracing, managed
  prompts, scoring), RapidFuzz entity resolution, OpenAI/ChatGPT/Perplexity for enrichment &
  summarization, MCP & agent-skills (skills-lock.json) AI-assisted workflows.
- **Data quality & testing:** dbt schema tests (not_null/unique/relationships/accepted_values),
  Great Expectations, pytest unit tests, SQL validation/sanitization, source freshness, ETL
  metadata/observability logging, data-contract tests (column presence and classification checked
  before a model builds), classification-based PII/confidential guards on external outputs.
- **DevOps / CI/CD:** GitLab CI (shared "jarvis" templates, lint stages, semantic-release,
  branch + prod deployments, code-quality reports), Cloud Build, Docker/BuildKit, Kubernetes
  rollout, uv package management, Ruff + SQLFluff + flake8 + isort linting, pre-commit hooks.
- **IaC / config:** containerization (Docker, docker-compose), Kubernetes manifests, External
  Secrets Operator, Bicep (Azure), VPC Service Controls networking.
- **Monitoring & alerting:** Dagster run-failure sensors → Slack & email, process-tracking tables.

---

## 1. AgeIn — Gig/Task Marketplace Analytics Platform

**Domain.** Two-sided gig/task marketplace (TaskRabbit-style, Finnish market). Modeled the full
marketplace lifecycle: members/experts, employers (private + B2B), tasks, applications, reviews,
transactions (Stripe), work categories, and GA4 behavioural data.

**Infrastructure.** GCP. Source: application **PostgreSQL** backend (read-only). Warehouse:
**PostgreSQL** DWH (`dm_staging` → `integration` → `reporting` schemas). Behavioural source:
**GA4 export in BigQuery** (EU). Deployed via Dagster Cloud.

**What was built.**
- End-to-end **ELT platform orchestrated in Dagster** unifying operational PostgreSQL + GA4 in
  BigQuery into a single Postgres analytics warehouse, with full cross-tool lineage (dbt sources
  annotated with Dagster asset keys).
- A **config-driven incremental ingestion framework** (`table_definitions.py` ~1600 lines +
  `etl_functions.py`) handling ~25 source entities × create/update/delete event streams, with
  watermark-based incremental loads, three load strategies (insert / delete+insert / replace),
  and automatic indexing.
- A **daily point-in-time snapshot data model** (snapshot spine + macro-generated SCD
  reconstruction) enabling historically accurate cumulative KPIs.
- **80+ dbt models** (dbt-core 1.7, dbt-postgres) across staging → integration → reporting layers
  using incremental `merge` materializations, surrogate keys, post-hook indexing, reusable Jinja
  macros, and a published dbt documentation site.
- Complex **GA4 extraction in BigQuery SQL** (UNNEST of nested user_properties, PIVOT into typed
  columns, suffix-partition incremental windowing) plus identity stitching to join anonymous
  behavioural data to known users.
- Business-facing **KPI marts**: user growth, engagement/platform usage, task-fulfilment funnels,
  and revenue/target-margin metrics segmented by region, category, and user type.

**Tools & practices.** Dagster (+ dagster-cloud, dagster-dbt, dagster-gcp), dbt 1.7
(dbt-postgres), pandas, SQLAlchemy + pg8000, BigQuery. Layered/medallion modeling, incremental
processing, snapshot/SCD pattern, documentation-as-code, env-var secret management, GitLab MR
workflow.

---

## 2. BritNed — Energy Interconnector Customer-Insights Platform

**Domain.** BritNed operates the subsea HVDC electricity interconnector between Great Britain and
the Netherlands (cross-border energy trading). Built a **Customer 360 / Customer Insights**
platform analyzing participant bidding behaviour, capacity allocation, pricing, revenue,
satisfaction (CSAT), and engagement across Long-Term / Day-Ahead / Intra-Day auction products.

**Infrastructure.** GCP (`sc-customerinsights-stg` / `-prd`). Warehouse: **BigQuery** (EU;
`raw` → `staging` → `datamart` schemas). Orchestration: **Dagster on Google Kubernetes Engine
(GKE)** (region europe-west4). Cross-project sync via BigQuery Data Transfer Service. Secrets via
GCP Secret Manager + External Secrets Operator into Kubernetes. Container images built in GitLab,
copied to Artifact Registry via Crane.

**What was built.**
- **7-source-system integration** (Empire auction API, Salesforce, Zendesk, JAO, ENTSO-E EIC,
  Survicate, Tractivity) ingested with **dlt** into BigQuery, with schema evolution.
- A sophisticated **Empire REST API integration**: parent→child fetch pattern that queries
  BigQuery to compute only the missing IDs to fetch (incremental), separate pipelines per auction
  type, plus finance, credit, nominations, and buy-now offers.
- A layered **dbt warehouse** (raw → staging → Kimball-style `dim_*`/`fct_*` star schema) with
  ~60+ staging and ~20 datamart models; advanced analytics SQL including **customer segmentation**
  (revenue quintiles via NTILE, bidding-frequency percentiles, customer lifecycle
  New/Growing/Stable/Declining/Churned/Reactivated via LAG/LEAD) and YoY growth comparisons.
- A full **Looker (LookML) BI layer** — 8 dashboards (bidding, commercial, engagement,
  interactive customer segmentation, overview) with ~40+ views, star-schema explores, datagroup
  caching, and global filters.
- **Bruno** versioned API request collections for the Empire API.

**Tools & practices.** Python 3.11 + **uv**; Dagster ≥1.11 (dagster-dbt, dagster-dlt,
dagster-gcp, dagster-slack, dagster-k8s, `dg` CLI / components model); **dlt[bigquery]**; dbt-core
≥1.10 + dbt-bigquery (dbt_utils, dbt_date); Ruff + SQLFluff; pre-commit. dbt tests
(unique/not_null/relationships/accepted_values/unique_combination). **GitLab CI/CD** with shared
"jarvis" pipeline: commitlint → **semantic-release** (CHANGELOG, tagging) → BuildKit Docker build
→ Crane push → `kubectl set image` GKE rollout (staging auto-deploy, prod manual approval).
Run-failure sensors → Slack + email. **MCP** (BigQuery toolbox + Atlassian/Jira) AI-assisted dev.

---

## 3. FFD (FrictionFreeDental) — Dental SaaS Marketing & Product Analytics Warehouse

**Domain.** Dental clinical SaaS. End-to-end analytics warehouse unifying HubSpot CRM/marketing,
GA4 product-usage behaviour, and Google Ads spend to drive marketing-attribution and
product-funnel analytics, including cross-platform identity stitching (GA4 pseudo-IDs / HubSpot
UTKs → known contacts → internal user IDs).

**Infrastructure.** GCP with separate dev/prod projects. Warehouse: **BigQuery** (partitioned +
clustered, `insert_overwrite`/`merge`, SCD Type-2). Orchestration: **Dagster Cloud** (serverless
branch + prod deployments). BI: **Power BI** (datasets refreshed programmatically from Dagster).

**What was built.**
- **Dagster ingestion assets** (~786 lines): `raw_hubspot_contacts` (HubSpot Search API
  incremental + SCD-2), `stg_hubspot_cookie_mapping` (identity-resolution via HubSpot UTK
  endpoint with rate-limiting/backoff), Google Sheets ingestion via gspread, and a `power_bi`
  asset triggering dataset refresh after dbt builds.
- **39 dbt models** (staging → datamart → reports) including a sophisticated GA4
  unnesting/pivoting model for ~90 product event types, Kimball `dim_`/`fct_` tables,
  `dim_users` multi-source identity stitching, and report models (`rpt_user_journey` funnel,
  `rpt_campaign_metrics` CPA/CTR).
- **ETL observability**: dedicated `metadata.*_etl_metadata` tables logging run id, load type,
  row counts and status; Dagster `MaterializeResult` metadata; dbt source freshness.
- ~186 dbt schema tests + a Python pytest package.
- Ingested **AI-enriched HubSpot fields** sourced from ChatGPT and Perplexity AI.

**Tools & practices.** Python 3.12 + **uv**; Dagster (dagster-cloud, dagster-dbt,
dagster-gcp-pandas, dagster-powerbi, dagster-slack); dbt-bigquery (dbt_utils, dbt_date);
hubspot-api-client, gspread, pandas-gbq. Ruff + SQLFluff, pytest. **GitLab CI/CD** with lint stage
(plus a custom guardrail forbidding hard-coded BigQuery project refs) and ephemeral branch
deployments per MR. Dagster schedule every 3h + failure sensor → Slack. Layered/medallion +
Kimball modeling, incremental loading, SCD-2.

> ⚠️ Security note: plaintext HubSpot access tokens were found hard-coded in some prototype
> scripts and an SQL file. These should be rotated/revoked and removed from history before the
> repo is shared or referenced publicly.

---

## 4. Gate Retail — Airline Catering Schedule-Change Data Mart (Azure)

**Domain.** Gate Group / Gate Retail (global airline catering & inflight retail). Built the
**Schedule Change Data Mart (SCDM)** for Wizz Air operations — automated monitoring and
notification of aircraft flight schedule changes so airport bases (LMPs) can react. Detects
schedule changes, ferry flights, route/aircraft swaps, overnight stays, missing aircraft, and
training/error flights; generates automated HTML email alerts and Power BI feeds.

**Infrastructure.** Fully **Microsoft Azure serverless / PaaS**: Azure Functions (Python, 14
HTTP-triggered functions), **Azure Logic Apps** (8 JSON workflows) for orchestration, **Azure SQL
Database** (T-SQL, 5-schema dimensional design), Azure Blob Storage staging, OneDrive / Office 365
triggers and email sending, Power BI serving.

**What was built.**
- **9 ingestion loaders** (Excel/PDF/CSV → `raw_data`) including a bespoke ~412-line **PDF parser**
  that reverse-engineers airline rotation-report tables across two template formats from
  unstructured text.
- **5 alert creators** producing per-LMP HTML email bodies, subjects, recipient lists and Excel
  attachments.
- A **layered T-SQL transformation engine** across 198 SQL files / 5 schemas (`raw_data` →
  `fact_data` → `schedule_change_reporting` + `process_tracking` + `barset_sync`), implementing a
  **change-data-capture** pattern (new vs archived state diffing), idempotent truncate-and-reload
  procedures, process-tracking/dependency-coordination logging, and data-retention cleanup.

**Tools & practices.** azure-functions, azure-storage-blob, SQLAlchemy + pyodbc (ODBC Driver 18),
pandas, PyPDF2, openpyxl/xlrd/xlsxwriter. Config-as-data alerting (JSON runtime params). Medallion
modeling, CDC, pipeline observability, automated reporting/alerting. Strong documentation set
(developer guide, architecture overview, dependency-flow, ops runbook). *Gaps: no automated tests,
no CI/CD, no IaC — manual deployment.*

---

## 5. AI Data Analyst — Agentic Text-to-SQL Finance Analyst (GCP)

**Domain.** Production conversational **text-to-SQL AI Data Analyst** for Supercharge internal
finance/BI. Non-technical users ask finance questions in **Slack**; the agent retrieves the right
table schemas, generates BigQuery SQL, executes it safely, and replies with a natural-language
summary plus an auto-generated chart. Covers deals, profitability, revenue, P&L, EBITDA/GM,
utilization, worklogs, eNPS and headcount. Includes an `energy_showcase/` client-facing demo
re-skinned for the energy vertical (programmatically built deck + Tailwind chat mockup).

**Infrastructure.** GCP, heavily used: **Cloud Run** (serverless, europe-west1, autoscaling
0–10), **Cloud Build** CI → Artifact Registry → Cloud Run, secrets via **Secret Manager**,
**BigQuery** (cross-project), vector store on **Cloud SQL PostgreSQL 17 + pgvector**, dbt
`manifest.json` in **GCS**. Runs inside a **VPC Service Controls** perimeter with a VPC connector;
authored a real production **incident runbook** resolving a three-way egress conflict (Cloud SQL
private IP / BigQuery / Langfuse via NAT). Docker + docker-compose; ngrok for local Slack dev.

**What was built.**
- A **production agentic text-to-SQL system** on **LangChain 1.x / LangGraph** (`create_agent`,
  compiled LangGraph agent) with a 4-tool self-correcting loop:
  1. `finance_manifest_search` — pgvector RAG over dbt metadata,
  2. `resolve_people_entity` — RapidFuzz fuzzy resolver with 24h BigQuery-backed cache,
  3. `execute_bigquery_sql` — validated/sanitized execution with LLM-friendly error feedback,
  4. `generate_chart` — branded matplotlib charts uploaded to Slack.
- A **dbt-metadata RAG pipeline**: GCS manifest → chunk per model/source → OpenAI
  `text-embedding-3-large` (3072-dim) → pgvector with **HNSW index + halfvec**; custom
  `ManifestRetriever` (cosine similarity) exposed as a LangChain retriever tool.
- **Slack integration** (Bolt: async ack, threaded memory, mrkdwn, one-click 👍/👎 feedback → Langfuse
  scores) and a secured REST API (timing-safe API-key auth).
- **Full LLM observability** with **Langfuse** (tracing, managed prompt versions with code
  fallback, sessions/users/tags, feedback scoring) incl. a server-version-compatibility shim.
- **SQL security**: SELECT-only validation, dangerous-keyword blocklist, injection prevention,
  forced LIMIT; zero-trust three-layer model (identity → metadata masking → BigQuery RLS).

**Tools & practices.** Python 3.12 + **uv** (`--frozen`); LangChain ~1.3 / LangGraph ~1.2 /
langchain-openai; OpenAI (`gpt-5.4`, `text-embedding-3-large`); pgvector + psycopg3 pool;
Langfuse ≥4.6; RapidFuzz; matplotlib; google-cloud-bigquery; pandas. Ruff + pre-commit + pytest;
**GitLab CI** (jarvis template, lint + deploy → Cloud Build → Cloud Run). **Agent-skills**
architecture (`skills-lock.json`, .agents/skills) with lockfile-managed reusable SKILL.md
packages — modern AI-assisted engineering workflow. Graceful degradation throughout.

---

## 6. SC Finance — Internal Finance & People Analytics Platform + Feedback Survey

**Domain.** Company-wide internal **Finance + People analytics** for Supercharge (entities in HU,
UK, NL, US, AT). Two domains: (a) consultancy finance analytics — project profitability, group
P&L, revenue forecasting, utilization, order book, IFRS9 receivables, EBITDA/GM/eNPS, rate cards,
FX, budget vs actual; (b) an **Employee/Employer Feedback Survey** pipeline computing eNPS and
using OpenAI to summarize free-text responses.

**Infrastructure.** GCP (`sc-finance-core-connect` prod / `-dev`). Warehouse: **BigQuery**
(`sc_finance_staging` → `sc_finance_datamart` → `sc_finance_reports` + `sc_finance_meta` for
watermarking). Orchestration: **Dagster Cloud / Dagster+** (dev + prod via `DEPLOYMENT_ENV`).

**What was built.**
- A **multi-source ingestion layer**: paginated/recursive API clients for **Jira** (users + JQL
  issue search) and **Tempo** (worklogs), plus ~30 **Google Sheets** ingestors that normalize
  messy spreadsheet data (header detection, melt reshaping, multilingual cleanup, UUID surrogate
  keys, multi-entity/multi-year concatenation).
- A **survey pipeline** with incremental Google Drive ingestion (compares file `modifiedTime`
  against a watermark table, delete+reload only changed sheets), BigQuery `UNPIVOT` ratings
  modeling, eNPS computation, and **GPT-powered (`gpt-4.1-mini`) text summarization** producing
  structured BigQuery tables — with logic to only run expensive OpenAI calls on new quarters.
- A disciplined hand-rolled **medallion ELT**: 100+ software-defined Dagster `@asset` definitions
  (assets.py ~4,300 lines) wired via explicit `deps`, mirrored by **87 version-controlled,
  linted BigQuery SQL models** (`datamart_*`, `report_*`) executed via pandas-gbq.

**Tools & practices.** Dagster 1.8.13 (dagster-gcp, dagster-gcp-pandas BigQuery IO manager,
dagster-cloud, dagster-openai), pandas, gspread, googleapiclient, requests; pandas-gbq. *No dbt —
a dbt-like staging→datamart→reports pattern implemented manually.* RetryPolicy (exponential
backoff + jitter) on every asset; daily schedule (cron `0 2 * * *`); `feedback_survey_job` and
`profitability_job`; `@run_failure_sensor` → Slack Block-Kit alerts. **GitLab CI/CD** (linting →
branch deploy → prod deploy) with sqlfluff/flake8/isort on changed files + a custom
"explicit_project_reference" guard; pre-commit. Incremental/CDC-style loads; pytest.

---

## 7. Siili / HUS — Healthcare Contact-Center Decision Support (Power Platform)

**Domain.** Microsoft **Power Platform (Power Apps + Dataverse)** decision-support / call-routing
solution ("TUPLA"/"RUORI") for **HUS (Helsinki University Hospital)** contact center, Musculoskeletal
& Plastic Surgery specialty, delivered via consultancy **Siili**. Guides switchboard operators
through a decision tree (Theme → follow-up → follow-up) to surface guidance text, unit-specific
exceptions, callback (CB) codes and phone numbers.

**Infrastructure.** Microsoft Power Platform: Power Apps Canvas app + an admin/content-management
canvas app, **Microsoft Dataverse** (~22 custom tables), **Power Platform Dataflows** (Power Query
ETL, Excel/SharePoint → Dataverse). Pilot/PoC, single DEV environment.

**What was built.**
- A working **Power Fx guidance engine** (Screen1.yml ~2,238 lines): collection caching, decision-
  tree dropdown cascades, multi-filter gallery (theme/category/subcategory/unit/search with AND
  logic), general-vs-additional card merging, and unit-specific vs fallback CB/phone resolution.
- A junction-table **Dataverse data model** (master + bridge tables for many-to-many) using
  **alternate keys** as logical FKs designed for **upsert** rather than delete-reload.
- **Delegation-aware Power Fx engineering** — explicit handling of the Dataverse 500/2000-row
  non-delegation limit (delegable text filters, replacing deep lookup chains with local joins).
- Multiple **debugged iterations** (BUGFIX_LOG.md) fixing real delegation / deep-lookup defects;
  offline tooling (macro-driven Excel admin panel, standalone HTML data-model simulator).
- A **DevOps modernization roadmap** (CLEANUP_AND_DEVOPS_PLAN.md): consolidate solutions/publishers,
  Git integration with main/dev/feature branching, DEV→TEST/UAT→PROD managed-solution promotion,
  CI/CD via **Power Platform CLI (`pac`)** + GitHub Actions with a Solution Checker quality gate,
  connection references + environment variables, and a planned **Python (uv, pandas, Dataverse Web
  API)** ETL to replace Dataflows.

**Tools & practices.** Power Apps (Canvas, Power Fx), Dataverse, Power Platform Dataflows
(Power Query), Excel/VBA tooling; planned Python (uv, pandas, openpyxl, Dataverse Web API);
`pac` CLI + powerplatform-actions. Source-control of Power Platform solutions (YAML/CSV exports),
dimensional/junction-table data modeling with alternate-key upserts, AI-assisted/prompt-driven
development (Prompts.md), architecture decision records.

---

## 8. Avalon — Insurance Data Lakehouse on Databricks (Azure)

**Domain.** Avalon is a commercial property insurance platform (submissions, quoting, underwriting,
bound policies, loss runs and claims). The data platform feeds five **Power BI** dashboards:
**Results** for external reinsurance carriers (loss ratio, bound premium, prorated TIV, rate
adequacy, TIV by wind tier), **Operations** for restricted management use (premium waterfall,
broker commission, Avalon margin, the book as of any past date), **Submissions & Hit Ratio**
(funnel, cycle times, declines, quote-to-bind), **Loss & Claims Analysis** and **Renewal Summary**.
Team project (Sep 2026 – present) with two other engineers.

**Infrastructure.** Azure **Databricks** with **Unity Catalog** (one catalog per environment,
`bronze` / `silver` / `gold_internal` / `gold_external` schemas), Delta tables, a PRO SQL warehouse
for dbt, job clusters under a team cluster policy, running as a per-environment service principal.
Source: the backend's PostgreSQL, read **only** through versioned `data_exchange_v*` contract views
(TLS verify-full, root CAs installed by a cluster init script). Gold is mirrored to **Microsoft
Fabric** for Power BI **Direct Lake**. Deployed only by GitLab CI from `main`.

**What was built.**
- A **bronze mirror** of the backend contract (`bronze_copy.py`, ~730 lines, PySpark over JDBC):
  each run finds the newest live contract schema, reads all 40 views in full as text, and writes a
  load log and a column-classification table; a Databricks SQL alert on the load log posts to
  Slack.
- A **schema-on-write silver layer**: 40 hand-written, typed `base_` models (one per contract view),
  5 `int_` business-rule models and a conformed **Kimball star schema** of 11 `dim_` and 14 `fct_`
  models (submissions funnel, quote versions, assignments, location terms and premiums, loss runs,
  policies, accounts, brokers, geography). Business inputs (IBNR factors, KPI parameters, submission
  states, red flags) come in as dbt seeds.
- **Data-contract tests** (custom generic dbt tests) that fail when a column silver uses is missing
  from the latest contract or its classification changed, so a breaking backend change stops the
  model before it builds.
- **Gold per dashboard**: one small star of `rpt_<dashboard>__*` tables with enforced dbt model
  contracts per Power BI dashboard (Submissions, Operations, Results so far). External
  (reinsurance-carrier) tables live in `gold_external`; a pytest check blocks any `confidential` or
  `pii` column from it.
- **Lakeflow Jobs as code** (Declarative Automation Bundle): `bronze_copy`, `dbt_build` (one
  `dbt build` of silver and gold) and `lakehouse_refresh` chaining them, with Slack failure
  notifications, timeouts and per-environment variables.
- Data-team docs: KPI definitions for the five dashboards, KPI-to-source data mapping (legacy SQL
  Server system vs the new platform), backend **gap analyses** per backend ticket, and dashboard
  mockups.

**Own contributions.** Built the first **silver datamart layer** and its `silver_build` /
`warehouse_refresh` jobs (ARM-289, ~110 files: dimensions, facts, intermediate models, seeds, unit
tests); the **Operations gold table** on the bound book (one row per premium-snapshot version and
policy location, premium-waterfall lines, ARM-1444); the **Results gold star** (in progress) for reinsurance
carriers (location terms, monthly earned exposure, periods, states, parameters); contract-release
pinning and a `full_read` re-load parameter for the bronze job; the gap analysis and data mapping for
four of the five dashboards; and the dashboard mockups.

**Tools & practices.** Databricks (Unity Catalog, Delta, Lakeflow Jobs, SQL warehouse, SQL alerts,
secret scopes, service principals), Declarative Automation Bundles + Databricks CLI, PySpark/JDBC,
dbt-core 1.12 + dbt-databricks (unit tests, model contracts, seeds, custom schema macro, custom
generic tests), Python 3.12/3.13 + **uv**, pytest, Ruff, SQLFluff, yamllint. **GitLab CI**
(commitlint → lint → pytest + `dbt parse` → `deploy-dev` as a CI service principal). Medallion +
Kimball modeling, data contracts, schema-on-write, column classification (PII / confidential),
infrastructure-as-code grants kept in a separate repo. **Claude Code** with a custom
`backend-system-gap-analysis` skill for checking backend code against data requirements.
