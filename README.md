# Enterprise Data Quality Monitoring System

## 🔍 Overview

This project implements a data governance and data quality monitoring system using Snowflake and Power BI. It simulates enterprise-level processes such as data validation, issue tracking, and governance reporting.

---

## 🧱 Architecture

* **Snowflake** – Data warehouse and processing
* **SQL** – Data quality rules and transformations
* **Power BI** – Data quality monitoring dashboard

---

## ⚙️ Key Features

* Defined **Critical Data Elements (CDEs)** for governance tracking
* Implemented automated data quality checks:

  * NULL validation
  * Referential integrity checks
  * Range validation
* Built a centralized **Data Quality Issue (DQI) tracking system**
* Implemented **issue lifecycle management** (OPEN / RESOLVED)
* Designed a **data quality scoring model**
* Developed an interactive **Power BI dashboard** for monitoring

---

## 📊 Dashboard Insights

* Total data quality issues
* High severity issue tracking
* Issue distribution by table
* Issue type breakdown (NULL, FK, RANGE)
* Issue resolution tracking (OPEN vs RESOLVED)

---

## 🗂️ Project Structure

```
data-quality-governance-snowflake/
│
├── data/
│   └── raw/
│
├── sql/
│   ├── 01_schema_setup.sql
│   ├── 02_staging_tables.sql
│   ├── 03_loading_tables.sql
|   ├── 04_data_governance.sql
│   └── 05_data_quality.sql
│
├── dashboards/
│   └── powerbi_screenshots/
│
├── docs/
│
└── README.md
```

---

## 🚀 Data Pipeline Flow

1. Data ingestion using Snowflake stages and COPY commands
2. Data stored in staging tables (customers, orders, transactions)
3. Data quality rules executed using SQL
4. Issues logged into DQI tracking table
5. Data quality metrics visualized in Power BI

---

## 🧠 Data Quality Rules Implemented

* **NULL Checks** → Missing critical fields
* **Referential Integrity Checks** → Broken relationships
* **Range Checks** → Invalid numeric values

---

## 📈 Outcome

* Improved visibility into data quality across datasets
* Enabled proactive detection of data issues
* Simulated enterprise-level governance workflows

---

## 🧩 Future Enhancements

* Integration with data governance tools (Collibra/Informatica)
* Automated scheduling using Snowflake tasks
* Real-time data quality monitoring

---

## 🏷️ Tech Stack

* Snowflake
* SQL
* Power BI
