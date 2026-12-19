# RIL 360 — Reliance Industries Sales & Financial Analytics

<p align="center">
<strong>An end-to-end business intelligence and financial analytics portfolio project</strong><br>
SQL Server · Python · Power BI · DAX · Data Quality
</p>

<p align="center">
<img src="https://img.shields.io/badge/Portfolio-Analytics-243B53?style=for-the-badge" alt="Portfolio analytics">
<img src="https://img.shields.io/badge/BI-Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI">
<img src="https://img.shields.io/badge/Database-SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server">
<img src="https://img.shields.io/badge/Language-Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
</p>

---

## Project Overview

RIL 360 is an independent business intelligence and financial analytics project focused on Reliance Industries Limited (RIL).

The project explores how financial, operational, business-segment, and market information can be organized and analyzed to support business understanding and decision-making.

The development workflow covers data preparation, Python processing, SQL Server data modelling, analytical queries, Power BI reporting, DAX measures, and data-quality checks.

## Data and Public Demonstration

The original analytical work involved researching publicly available Reliance Industries financial reports, quarterly results, business-segment information, and historical market data.

Because some third-party data redistribution permissions have not been confirmed, the public dashboard demonstration uses independently generated synthetic data.

**Important:** The synthetic values are illustrative examples. They do not represent actual Reliance Industries or NIFTY 50 financial or market performance.

The synthetic dataset was generated independently using programmed rules and sample business scenarios. It was loaded into a separate SQL Server demonstration database and connected to the Power BI report.

This allowed the dashboard structure and technical implementation to be demonstrated without publicly redistributing restricted source datasets.

The demonstration showcases:
- Data modelling and table relationships.
- SQL Server integration.
- DAX measures and calculated KPIs.
- Interactive filters and report navigation.
- Financial and operational trend visualizations.
- Data-quality and methodology reporting.

The original research work and synthetic demonstration environment are maintained separately.

## What the Project Covers

- Annual financial performance and multi-year trends.
- Quarterly company performance and segment analysis.
- Business KPI comparisons across operating groups.
- Monthly share-price and market-context analysis.
- Valuation trends and earnings-event context.
- Data validation, source traceability, and methodology.

## Power BI Dashboard — Seven Pages

The report contains seven analytical pages:

| No. | Dashboard Page | Analytical Focus |
|---:|---|---|
| 1 | Executive Overview | High-level financial and business overview |
| 2 | Annual Financial Performance | Annual financial trends and comparisons |
| 3 | Stock Market Performance | Market trends and benchmark analysis |
| 4 | Quarterly Performance & Segment Analysis | Quarterly results and segment performance |
| 5 | Business KPI Deep Dive | Business-level operating indicators |
| 6 | Valuation & Earnings Events | Valuation metrics and event context |
| 7 | Data Quality & Methodology | Data validation and source information |

### Dashboard Preview Screenshots

All seven screenshots are available in the [`05_Previews`](05_Previews/README.md) folder.

| Dashboard Page | Preview |
|---|---|
| Executive Overview | [View Screenshot](05_Previews/01_Executive_Overview.png) |
| Annual Financial Performance | [View Screenshot](05_Previews/02_Annual_Financial_Performance.png) |
| Stock Market Performance | [View Screenshot](05_Previews/03_Stock_Market_Performance.png) |
| Quarterly Performance & Segment Analysis | [View Screenshot](05_Previews/04_Quarterly_Performance_Segment_Analysis.png) |
| Business KPI Deep Dive | [View Screenshot](05_Previews/05_Business_KPI_Deep_Dive.png) |
| Valuation & Earnings Events | [View Screenshot](05_Previews/06_Valuation_Earnings_Events.png) |
| Data Quality & Methodology | [View Screenshot](05_Previews/07_Data_Quality_Methodology.png) |

**Dashboard access:** The report was developed and tested locally in Power BI Desktop. A public interactive Power BI link is not currently available. The screenshots provide a visual demonstration of the report.

**Screenshot data notice:** All displayed demonstration values are synthetic and illustrative, not actual Reliance Industries or NIFTY 50 results.

## Solution Architecture

```text
Research and authorized source material
                 |
                 v
       Data preparation
                 |
                 v
       Python processing
                 |
                 v
       SQL Server database
       +-- stg: staging layer
       +-- dw : dimensions and facts
       +-- mart: analytical reporting layer
                 |
                 v
       Power BI semantic model
                 |
                 v
       DAX measures and KPIs
                 |
                 v
       Seven-page dashboard
                 |
                 v
       Business analysis and
       data-quality validation
```

The public demonstration uses a separate synthetic SQL Server database. It is not connected to or populated with the original research datasets.

## Technical Implementation

| Area | Technology | Purpose |
|---|---|---|
| Database | Microsoft SQL Server | Data storage and analytical modelling |
| Data Processing | Python | Data preparation and processing workflows |
| Connectivity | pyodbc and ODBC Driver | Python-to-SQL Server connection |
| Business Intelligence | Power BI Desktop | Interactive dashboard development |
| Data Transformation | Power Query | Data cleaning and transformation |
| Calculations | DAX | Measures and business KPIs |
| Version Control | Git and GitHub | Code management and project documentation |

### Dashboard Model Summary

- 7 report pages.
- 19 model tables.
- 38 model relationships.
- 27 DAX measures.
- SQL Server data connectivity.
- Interactive slicers and visualizations.

## Repository Structure

```text
RIL-360-Sales-Analytics/
|
|-- README.md
|-- .gitignore
|
|-- 01_Documentation/
|   |-- Architecture.md
|   |-- Data_Sources_and_Licensing.md
|   |-- Dashboard_Guide.md
|   |-- Methodology.md
|   |-- Reproduction_Guide.md
|
|-- 04_SQL/
|   |-- 01_Architecture/
|
|-- 05_Previews/
|   |-- README.md
|   |-- Seven dashboard screenshots
|
|-- 06_Python/
    |-- 03_Staging_Load/
        |-- 01_test_ril360_connection_v2.py
        |-- ril360_loader_config.py
        |-- RIL_360_Phase4_2_requirements.txt
```

The repository contains selected reviewed code, documentation, and dashboard screenshots. It is not a complete one-command deployment package.

## Data Quality and Responsible Publication

Data preparation and validation are important parts of this project.

The analytical workflow considers:
- Source identification and traceability.
- Date and record-count validation.
- Data types and key consistency.
- Reported versus calculated returns.
- Relationships between fact and dimension tables.
- Clear documentation of assumptions and limitations.

Raw and validated research datasets, populated database exports, private backups, and unapproved third-party assets are excluded from the public repository.

Public accessibility of a dataset does not automatically grant permission to redistribute it. The project documentation records the source and publication-review status.

See [Data Sources and Licensing](01_Documentation/Data_Sources_and_Licensing.md).

## Local Setup

### Requirements

- Windows.
- Microsoft SQL Server.
- Microsoft ODBC Driver 17 or 18.
- Python 3.
- Git.
- Power BI Desktop.

### 1. Clone the repository

```powershell
git clone https://github.com/SiddarthThota/RIL-360-Sales-Analytics.git
Set-Location RIL-360-Sales-Analytics
```

### 2. Install Python dependencies

```powershell
python -m pip install -r .\06_Python\03_Staging_Load\RIL_360_Phase4_2_requirements.txt
```

### 3. Configure the SQL Server connection

```powershell
$env:RIL360_SQL_SERVER = "localhost"
$env:RIL360_DATABASE = "RIL360"
```

Change these values to match your local SQL Server instance and database.

### 4. Run the connection test

```powershell
python .\06_Python\03_Staging_Load\01_test_ril360_connection_v2.py
```

The included test checks SQL Server connectivity and performs a read-only query.

### Important Limitations

- The included SQL scripts are selected architecture and schema components, not a complete populated database installation.
- The public repository does not contain every data-loading script or reporting view.
- The Python configuration is a safe template; the complete private data-loader implementation is not included.
- Reproducing the original research analysis requires authorized source data and the corresponding development workflow.
- Review SQL scripts before executing them against any database.

## Project Documentation

- [Architecture](01_Documentation/Architecture.md)
- [Data Sources and Licensing](01_Documentation/Data_Sources_and_Licensing.md)
- [Dashboard Guide](01_Documentation/Dashboard_Guide.md)
- [Methodology](01_Documentation/Methodology.md)
- [Reproduction Guide](01_Documentation/Reproduction_Guide.md)
- [Dashboard Preview Screenshots](05_Previews/README.md)

## Disclaimer

RIL 360 is an independent educational and portfolio project. It is not affiliated with or endorsed by Reliance Industries Limited.

Synthetic demonstration values are not actual company results. This project is not investment research or a recommendation to buy or sell securities.

---

<p align="center">
<sub>RIL 360 · Independent Sales & Financial Analytics Portfolio Project</sub>
</p>
