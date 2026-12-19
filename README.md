# RIL 360 — Reliance Industries Sales & Financial Analytics

<p align="center"><strong>An end-to-end business intelligence and financial analytics portfolio project</strong><br>SQL Server · Python · Power BI · DAX · Data Quality</p>

<p align="center">
<img src="https://img.shields.io/badge/Portfolio-Analytics-243B53?style=for-the-badge" alt="Portfolio analytics">
<img src="https://img.shields.io/badge/BI-Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI">
<img src="https://img.shields.io/badge/Database-SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server">
<img src="https://img.shields.io/badge/Language-Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
</p>

---

## Project overview

RIL 360 is an independent analytics project focused on Reliance Industries Limited (RIL). It brings together company financial performance, quarterly operating indicators, business-segment KPIs, market performance, valuation metrics, earnings events, and data-quality checks.

The full development workflow spans source preparation, Python processing, a SQL Server analytical warehouse, reporting views, a Power BI semantic model, and an interactive seven-page report.

> **Current public-release status:** This repository contains selected reviewed code and setup documentation. The full PBIP/PBIX report, semantic model, source datasets, and certain visual/theme resources are not included while redistribution rights and public-data exposure are reviewed. The Power BI report is not yet publicly hosted.

## Data and Public Demonstration

This project was developed using publicly available Reliance Industries financial disclosures, quarterly results, business-segment information, and historical market data.

The development workflow included data preparation, SQL Server data modelling, Python-based processing, and Power BI dashboard development.

**Important — Public Demo Data:** The public Power BI demonstration uses independently generated synthetic data. These values are illustrative and do not represent actual Reliance Industries or NIFTY 50 performance.

A separate synthetic database was created to demonstrate the dashboard without publicly redistributing third-party datasets whose redistribution permissions have not been confirmed.

The demonstration showcases the dashboard design, data model, relationships, DAX measures, KPIs, filters, and analytical approach.

The original research data and synthetic demonstration data are maintained separately. Synthetic figures must not be interpreted as actual company results.

## What the analysis covers

- Annual financial performance and multi-year trends.
- Quarterly company performance and segment analysis.
- Business KPI comparisons across operating groups.
- Monthly share-price performance and market context.
- Valuation trends and earnings-event context.
- Data validation, source traceability, and methodology.

## Power BI report — seven pages

| # | Page | Analytical focus |
|---:|---|---|
| 1 | Executive Overview | High-level company performance |
| 2 | Annual Financial Performance | Long-term financial trends |
| 3 | Quarterly Performance & Segment Analysis | Quarterly results and segment movement |
| 4 | Business KPI Deep Dive | Operating indicators across business groups |
| 5 | Stock Market Performance | Share-price history and market context |
| 6 | Valuation & Earnings Events | Valuation measures and event context |
| 7 | Data Quality & Methodology | Validation, source context, and definitions |

The report was developed and locally validated in Power BI Desktop. Screenshots and a public interactive link will be added after the publication review.

## Solution architecture

```text
Authorized source material
          |
          v
Source preparation & validation
          |
          v
Python processing / staging
          |
          v
SQL Server — RIL360
  +-- stg  : staging layer
  +-- dw   : dimensions and facts
  +-- mart : reporting views
          |
          v
Power BI semantic model
          |
          v
Seven-page interactive report
          |
          v
Business analysis & data-quality review
```

This is the logical architecture of the full project. The public repository is a selected code release, not a complete one-command deployment package.

## Technology

| Area | Technology | Purpose |
|---|---|---|
| Database | Microsoft SQL Server | Warehouse and analytical data layer |
| Processing | Python | Data preparation and ETL workflows |
| Connectivity | pyodbc / Microsoft ODBC Driver | Python-to-SQL Server connectivity |
| BI | Power BI Desktop | Interactive report authoring |
| Semantic layer | DAX and Power Query | Measures and transformations |
| Version control | Git and GitHub | Source control and documentation |

## Repository structure

```text
RIL-360-Sales-Analytics/
├── README.md
├── .gitignore
├── 01_Documentation/
│   ├── Architecture.md
│   ├── Data_Sources_and_Licensing.md
│   ├── Dashboard_Guide.md
│   ├── Methodology.md
│   └── Reproduction_Guide.md
├── 04_SQL/
│   └── 01_Architecture/
│       ├── RIL_360_Phase4_1_Geography_Patch.sql
│       └── RIL_360_Phase4_1_SQL_Architecture_v2_UnicodeCorrected.sql
├── 05_Previews/
│   └── README.md
└── 06_Python/
    └── 03_Staging_Load/
        ├── 01_test_ril360_connection_v2.py
        ├── ril360_loader_config.py
        └── RIL_360_Phase4_2_requirements.txt
```

The folder numbering reflects the wider development workflow. The public repository contains selected components only; it is not a complete deployment package.

## Public-release and data policy

The repository intentionally excludes raw, intermediate, and validated datasets; populated database exports; credentials and local settings; the PBIP/PBIX report and semantic model pending review; third-party visual/theme resources until redistribution terms are confirmed; and private development backups.

Public accessibility of a source does not automatically grant permission to redistribute its contents or republish derived datasets. Sources and assets will be added only after the relevant rights and disclosure checks are complete.

This is an independent educational and portfolio project. It is not affiliated with, endorsed by, or an official publication of Reliance Industries Limited.

## Local setup

### Requirements

- Windows and Microsoft SQL Server for the local database workflow.
- Microsoft ODBC Driver 17 or 18 for SQL Server.
- Python 3 and Git.
- Power BI Desktop, if working with the separately maintained report project.

### 1. Clone the repository

```powershell
git clone https://github.com/SiddarthThota/RIL-360-Sales-Analytics.git
Set-Location RIL-360-Sales-Analytics
```

### 2. Install Python connection-test dependencies

```powershell
python -m pip install -r .\06_Python\03_Staging_Load\RIL_360_Phase4_2_requirements.txt
```

### 3. Set the SQL Server connection for this PowerShell session

```powershell
$env:RIL360_SQL_SERVER = "localhost"
$env:RIL360_DATABASE = "RIL360"
```

Change these values to match your SQL Server instance and database.

### 4. Run the read-only connection test

```powershell
python .\06_Python\03_Staging_Load\01_test_ril360_connection_v2.py
```

The test checks connectivity and performs a read-only query. The configuration template stores no username or password.

### Important limitations

- The included SQL scripts are selected architecture/schema components, not a complete populated database installation.
- They do not include all data-loading scripts or every reporting view required to reproduce the report.
- The Python configuration is a safe template; full data-loader implementation files are not included in this public release.
- Reproduction requires authorized source data and the corresponding full development workflow.
- Review SQL scripts before execution; use a development/test database and back up any existing target database before schema changes.

## Project documentation

- [Architecture](01_Documentation/Architecture.md)
- [Data sources and licensing](01_Documentation/Data_Sources_and_Licensing.md)
- [Dashboard guide](01_Documentation/Dashboard_Guide.md)
- [Methodology](01_Documentation/Methodology.md)
- [Reproduction guide](01_Documentation/Reproduction_Guide.md)
- [Dashboard preview images](05_Previews/README.md)

## Disclaimer

This project is for educational and portfolio demonstration purposes only. It is not investment research or a recommendation to buy or sell securities, and it is not an official statement by Reliance Industries Limited. Interpret financial and market figures with their source dates, definitions, and limitations in mind.

---

<p align="center"><sub>RIL 360 · Independent Sales & Financial Analytics Portfolio Project</sub></p>
