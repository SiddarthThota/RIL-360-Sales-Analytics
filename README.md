# Reliance Industries 360° Sales & Financial Analytics

An end-to-end data analytics project focused on Reliance Industries Limited (RIL), developed using SQL Server, Python, Excel, Power BI, and DAX.

The project analyzes financial performance, business KPIs, quarterly trends, stock market performance, valuation metrics, and data quality through a structured data warehouse and an interactive Power BI dashboard.

## Project Overview

The solution follows a layered analytics architecture:

- **Data preparation:** Source data validation and preparation.
- **ETL:** Python-based data loading and processing.
- **Data warehouse:** SQL Server staging, dimension, fact, and mart layers.
- **Reporting:** SQL reporting views and a Power BI semantic model.
- **Visualization:** Interactive seven-page Power BI dashboard.
- **Validation:** SQL-based data quality checks and analytical validation.

## Dashboard Pages

1. Executive Overview
2. Annual Financial Performance
3. Quarterly Performance & Segment Analysis
4. Business KPI Deep Dive
5. Stock Market Performance
6. Valuation & Earnings Events
7. Data Quality & Methodology

## Technology Stack

- Microsoft SQL Server
- Python
- Microsoft Excel
- Power BI Desktop
- Power BI Project (PBIP)
- DAX
- Power Query

## Public Repository Contents

This initial code release contains:

- Two SQL scripts: initial SQL architecture/core table definitions and an annual geography schema patch.
- Python SQL Server connection test, sanitized configuration template, and requirements file.
- Configurable SQL Server connection parameters.
- Project overview and setup documentation.

The Power BI PBIP report, semantic model, and referenced Fluent2 theme resource are temporarily excluded from this initial release pending verification of redistribution rights. They remain part of the separate development project.

The SQL scripts are limited schema/setup components. They are not a complete database installation, data-loading, or reporting-view deployment package. They have not been executed as part of this public-release preparation.

The included Python connection test performs a read-only SQL query. Data-loading scripts are not included in this release candidate.

## Dataset Availability and Reproducibility

The project was developed and locally validated using financial, business KPI, market, and valuation datasets.

The underlying raw, intermediate, and validated datasets are **not included in this public repository**.

Certain source datasets may be subject to third-party ownership, licensing, or redistribution restrictions. They are therefore kept outside the public repository unless the necessary permissions for redistribution are confirmed.

The purpose of this repository is to make the analytical implementation and reporting structure transparent and reviewable.

To reproduce the complete analytical results, users must obtain the relevant datasets through authorized sources and configure their own SQL Server environment.

The absence of datasets from this repository does not mean that the analytical implementation was not developed or validated. The project was developed and tested locally using the datasets available in the development environment.

## Local Setup

### Requirements

- Microsoft SQL Server.
- Power BI Desktop.
- Python.
- Microsoft ODBC Driver 17 or 18 for SQL Server.
- Authorized source datasets, if reproducing the complete analytical results.

### SQL Server setup

The included SQL scripts are under `04_SQL/01_Architecture/`.

Review both scripts before execution. The initial architecture script can create the `RIL360` database if it does not exist and creates core schemas and tables. The geography patch adds geography-related objects.

Run scripts only against an intended development or test SQL Server instance, in the appropriate order, and only with the required permissions. Back up any existing target database before making schema changes.

These scripts alone do not create the complete populated warehouse or all reporting views required to reproduce the dashboard.

### Test the SQL Server connection

Open PowerShell in the `06_Python/03_Staging_Load/` folder.

Install requirements:

```powershell
python -m pip install -r RIL_360_Phase4_2_requirements.txt
```

Set your SQL Server instance for the current PowerShell session:

```powershell
$env:RIL360_SQL_SERVER = "localhost"
$env:RIL360_DATABASE = "RIL360"
```

Replace `localhost` with your own SQL Server instance if necessary. Then run:

```powershell
python .\01_test_ril360_connection_v2.py
```

The test uses Windows integrated authentication and performs a read-only query to check the connected server and database. The configuration template contains no stored username or password.

The connection string enables encryption and uses `TrustServerCertificate=yes`, which skips certificate validation. Review this setting and configure certificate validation appropriately for production environments.



## Project Status

- Seven-page Power BI dashboard developed.
- SQL Server data warehouse and reporting architecture implemented.
- Python-based ETL workflows developed in the full project; data-loading scripts are excluded from this release candidate.
- Semantic model and DAX measures developed.
- Local report and data validation completed.
- Public dataset redistribution and licensing review remains separate from the code release.

## Disclaimer

This is an independent educational and analytical project. It is not affiliated with, endorsed by, or an official publication of Reliance Industries Limited.

The analysis is for educational and portfolio demonstration purposes only and should not be interpreted as investment advice.