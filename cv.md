# Balázs Járó
*Senior Data Engineer*

**Contact**
✉️ - jarobalazs@gmail.com
📱 - +36-30-757-1638
🗺️ - Székesfehérvár

---

## Experience
### SUPERCHARGE
**Senior Data Engineer**
*Nov. 2023 - Present • 3 years*

As a Senior Data Engineer, I design and deliver **end-to-end, production data and AI platforms** across multiple industries — gig marketplaces, cross-border energy trading, dental SaaS, airline catering, healthcare, commercial property insurance, and internal finance & people analytics. I work primarily on a modern **Dagster + dbt + BigQuery** stack on **Google Cloud Platform**, complemented by **dlt** for ingestion and **LangChain / LangGraph** agentic AI, alongside **Azure** (Databricks, Functions, Logic Apps, SQL, Power Platform) for Microsoft-centric engagements. My focus is scalable ELT architecture, data quality, cloud-native orchestration, and increasingly **LLM/AI engineering**.

##### **Key Contributions & Projects:**
✅ **Orchestration & ELT Pipelines** – Built and operated **Dagster**-orchestrated platforms across projects (Dagster Cloud and self-hosted on **GKE / Kubernetes**), using software-defined assets with explicit lineage, schedules, run-failure sensors, and retry policies, plus **Databricks Lakeflow Jobs** deployed as code (Declarative Automation Bundles). Engineered **incremental, watermark-based ingestion** from a broad set of sources — REST APIs (**HubSpot, Salesforce, Zendesk, Jira, Tempo, Empire, JAO, Google Ads**), **GA4** exports, **Google Sheets/Drive**, and unstructured **PDF/Excel** documents — using **dltHub** and custom config-driven ingestion frameworks.

✅ **Cloud & Data Warehousing** – Designed multi-layered, **medallion-style data warehouses** (raw → staging → datamart/reports) in **BigQuery**, **PostgreSQL** and a **Databricks lakehouse** (Unity Catalog, Delta) on Azure, applying **Kimball dimensional modeling** (star schemas, surrogate keys), incremental materializations, **SCD Type-2** and point-in-time snapshot patterns.

✅ **Data Transformation** – Used **dbt** for modular, tested, documented modeling, integrating dbt lineage into Dagster via custom translators; also delivered advanced analytics SQL including customer segmentation (NTILE/percentile ranking, lifecycle stages via LAG/LEAD) and marketing-attribution / funnel models.

✅ **AI / LLM Engineering** – Built a **production agentic text-to-SQL "AI Data Analyst"** on **LangChain** that lets business users query the finance warehouse from **Slack**: a self-correcting 4-tool agent (pgvector **RAG** over dbt metadata, fuzzy entity resolution, validated BigQuery execution, chart generation), deployed serverless on **Cloud Run**. Implemented a dbt-metadata **RAG pipeline** (OpenAI `text-embedding-3-large` → **pgvector** HNSW/halfvec), full **Langfuse** observability (tracing, managed prompts, feedback scoring), and SQL-injection-safe execution.

✅ **Data Quality & Testing** – Established data-quality frameworks with **dbt schema and unit tests**, **data-contract tests** that stop a model when its source contract changes, classification-based PII guards on external outputs, **Great Expectations**, source-freshness checks, ETL metadata/observability logging, and **pytest** unit tests — improving reliability and trust across pipelines.

✅ **DevOps, CI/CD & IaC** – Implemented **GitLab CI/CD** (shared pipeline templates, lint stages, **semantic release**, code-quality reports, branch + production deployments), **Cloud Build → Cloud Run**, **Docker/BuildKit** images, **Kubernetes** rollouts to GKE, and **Databricks bundles** deployed from CI as a service principal. Managed reproducible environments with **uv**, linting via **Ruff / SQLFluff**, **pre-commit** hooks, and secrets via **GCP Secret Manager**. On Azure, used serverless **Functions + Logic Apps**, and **Power Platform / Dataverse** with a managed-solution CI/CD roadmap.

✅ **BI & Serving** – Delivered insights through **Looker (LookML)** dashboards, **Power BI**, **Quicksight** and self-hosted **Superset**, published **dbt documentation** sites, and Slack-native conversational analytics, enabling self-service across business teams.

##### Technical Expertise:
🔹 Cloud Platforms: **Google Cloud Platform (BigQuery, Cloud Run, Cloud Build, GKE, Cloud SQL, GCS, Secret Manager, VPC-SC), Microsoft Azure (Databricks, Functions, Logic Apps, SQL, Power Platform), AWS**
🔹 Databases: **BigQuery, Databricks (Unity Catalog, Delta), PostgreSQL, SQL Server, Snowflake, pgvector**
🔹 Orchestration & ETL/ELT: **Dagster, Databricks Lakeflow Jobs, dbt, dlt, Azure Logic Apps, Python, SQL, pandas**
🔹 AI / LLM Engineering: **LangChain, LangGraph, OpenAI, RAG (pgvector), Langfuse, MCP & agent skills**
🔹 BI & Visualization: **Looker (LookML), Power BI, Apache Superset, AWS QuickSight, dbt docs**
🔹 DevOps & IaC: **GitLab CI/CD, Docker, Kubernetes, uv, Ruff/SQLFluff, pre-commit, Bicep**
🔹 Data Governance: **dbt tests, data contracts, Great Expectations, CDC, fault detection, data validation, process automation**

---

### AUTOWALLIS GROUP
**Senior BI Developer**
*Apr. 2023 - Nov. 2023 • 8 mons*

At AutoWallis Group, I was responsible for the **evaluation and development of BI requirements**, ensuring effective
data integration and visualization strategies. My responsibilities included:

✅ **BI Strategy & Development** – Assessed and implemented **business intelligence solutions** to support
data-driven decision-making.

✅ **Cloud Data Management** – Designed and managed **data integrations, storage models, and ETL workflows** using
**Microsoft Azure SQL Server, Data Factory, and Blob Storage**.

✅ **Data Visualization** – Developed **interactive Power BI dashboards**, enabling advanced reporting and analytics.

##### Technical Expertise:

🔹 Cloud Platforms: **AWS, Microsoft Azure**
🔹 Databases: **SQL Server, PostgreSQL, Redshift, MySQL, Greenplum**
🔹 ETL & Data Pipelines: **Azure Data Factory, Talend, HVR, Python, SQL**
🔹 BI & Visualization: **Power BI, Tableau**
🔹 Data Governance: **Fault detection, data validation, and process automation**

---

### **STARSCHEMA LTD.**  
**BI Developer**  
*May 2022 - Apr 2023 • 11 months*  

As a **BI Developer**, I was responsible for designing and implementing **business intelligence solutions**, focusing on **data pipeline development, ETL processes, and analytics**. My key contributions included:  

✅ **BI Development & Automation** – Developed and optimized **ETL workflows** and **data transformation processes** using **Python and SQL**.  

✅ **End-to-End Solution Implementation** – Designed, implemented, and tested **BI solutions** based on customer requirements, ensuring a seamless transition to production.  

✅ **Data Management & Integration** – Assessed, planned, and implemented **data collection, storage, and processing solutions** to improve data availability and accuracy.  

✅ **Technical Documentation & Knowledge Sharing** – Provided **comprehensive documentation and knowledge transfer** to operational teams, supporting long-term system maintenance.  

**Database Administrator**  
*Jun 2021 - May 2022 • 1 year*  

In my role as a **Database Administrator**, I managed the **operation and optimization of data warehouses**, supporting ETL tools, reporting solutions, and overall data infrastructure. My responsibilities included:  

✅ **Data Warehouse Management** – Administered **PostgreSQL, Redshift**, and other database systems to ensure optimal performance and availability.  

✅ **ETL & Data Processing Optimization** – Monitored and improved **ETL workflows**, enhancing efficiency in data ingestion and transformation processes.  

✅ **Technical Support & Issue Resolution** – Provided **L3-level support**, troubleshooting complex **database, ETL, and reporting issues** for internal teams and end users.  

✅ **Version Control & Infrastructure Management** – Maintained database versioning using **GitHub**, managed database permissions, and implemented best practices for data security and governance.  

✅ **Cloud & Automation** – Worked with **AWS services**, ensuring seamless integration and scalability of cloud-based data solutions.  

**Business Intelligence Support**  
*Sep 2020 - Jun 2021 • 10 months*  

As part of the **BI Support Team**, I played a key role in ensuring data integrity, system reliability, and proactive issue resolution for BI operations. My main tasks included:  

✅ **Data Quality & Discrepancy Detection** – Monitored and analyzed **data inconsistencies**, assisting BI teams in troubleshooting and resolving data issues.  

✅ **Technical Support & Troubleshooting** – Provided **L2-level support**, managing support tickets and ensuring prompt resolution of **database, ETL, and reporting errors**.  

✅ **Server & Database Monitoring** – Supervised **server, database, and data loading processes**, collaborating with international teams to maintain system performance.  

✅ **Cross-Functional Communication** – Acted as a bridge between **technical and business teams**, ensuring proactive issue resolution and clear communication.  

✅ **BI & ETL Tools** – Worked with **Tableau, Talend, HVR, MySQL, Pivotal Greenplum**, and Excel for data processing and reporting.  


##### Technical Expertise:

🔹 Cloud Platforms: **AWS**
🔹 Databases: **PostgreSQL, Redshift, MySQL, Greenplum**
🔹 ETL & Data Pipelines: **Talend, HVR, Python, SQL**
🔹 BI & Visualization: **Tableau**
🔹 Data Governance & Automation: **Fault detection, data validation, version control**

---

## EDUCATION
**Mechatronics Engineer BSC • University of Pannonia**
*2016 - 2020 • Bachelor‘s Degree, Engineer in Mechatronics*

**Economics in Tourism and Catering BA • University of Pannonia**
*2011 - 2015 • Bachelor‘s Degree, Economist in Tourism and Catering*

**English Language and IT Class • Lóczy Lajos Highschool**
*2006 - 2011 • Graduation Certificate*

---
## Skills
- **English language (Fluent)**
- **German language (Passive)**
- **Driving license B category**
- **ECDL certificate**
- **AWS Certified Cloud Practitioner Certificate**
- **Anthropic Building with the Claude API Certificate**