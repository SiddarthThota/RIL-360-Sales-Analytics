# RIL 360 — Reproduction and Setup Guide

## Scope and limitations

This public repository contains selected SQL architecture material, Python connectivity utilities, and documentation. It does not contain the original source datasets, populated database, complete ETL implementation, all reporting views, or the complete Power BI project.

Cloning this repository alone will not reproduce the original RIL 360 report.

## Prerequisites

- Windows.
- Microsoft SQL Server.
- Microsoft ODBC Driver 17 or 18 for SQL Server.
- Python 3 and Git.
- Power BI Desktop for report development.

## Python connectivity check

From the repository root:

```powershell
python -m pip install -r .\06_Python\03_Staging_Load\RIL_360_Phase4_2_requirements.txt
$env:RIL360_SQL_SERVER = "localhost"
$env:RIL360_DATABASE = "RIL360"
python .\06_Python\03_Staging_Load\01_test_ril360_connection_v2.py
```

The connection test is read-only. Set the environment variables to match your own SQL Server environment. Do not commit credentials or machine-specific connection settings.

## SQL scripts

The scripts under `04_SQL/01_Architecture/` are selected architecture/schema components. Review the full script before execution. Use an isolated development database and take appropriate backups before running any schema-changing statements.

## Full reproduction

A complete reproduction requires the original project artifacts and source datasets that the user is authorized to use, plus the complete ETL, warehouse, reporting-view, and Power BI workflows. These are intentionally not included in this public repository pending source-rights and publication review.
