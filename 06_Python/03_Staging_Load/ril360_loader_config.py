"""
RIL 360 - Public SQL Server Configuration Template
No credentials are stored in this file.
"""

import os
from pathlib import Path

PROJECT_ROOT = Path(os.getenv("RIL360_PROJECT_ROOT", str(Path(__file__).resolve().parents[2]))).resolve()

SOURCE_XLSX = Path(os.getenv("RIL360_SOURCE_XLSX", str(PROJECT_ROOT / "03_Clean_Data" / "RIL_360_Validated_Data_Master.xlsx"))).resolve()

SQL_SERVER = os.getenv("RIL360_SQL_SERVER", "localhost")
DATABASE = os.getenv("RIL360_DATABASE", "RIL360")

PREFERRED_DRIVERS = [
    "ODBC Driver 18 for SQL Server",
    "ODBC Driver 17 for SQL Server",
]

# Fail-safe defaults; no loader scripts are included.
DRY_RUN = True
LOAD_SCOPE = "none"
BATCH_SIZE = 500
