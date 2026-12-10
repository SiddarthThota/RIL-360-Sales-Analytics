# RIL 360 — Reproduction and Setup Guide

## Scope
The initial public repository provides selected SQL architecture files and Python connectivity utilities. It does not contain the full datasets, populated database, complete ETL implementation, or Power BI report project. Cloning this repository alone will not reproduce the final dashboard.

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

The connection test is read-only. Set the environment variables to match your own SQL Server environment.

## SQL scripts
The scripts under `04_SQL/01_Architecture/` are selected architecture/schema components. Read them before execution. Use a disposable development/test database and back up any existing target database before making schema changes.

## Full reproduction
A complete reproduction requires authorized source datasets and the full ETL, warehouse, reporting-view, and Power BI artifacts. These are intentionally not included in the initial public release pending review.
