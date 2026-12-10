"""
RIL 360 - Phase 4.2 SQL Server Connection Test v2
Uses the same ril360_loader_config.py as the main ETL loader.
"""

import sys
import pyodbc

from ril360_loader_config import SQL_SERVER, DATABASE, PREFERRED_DRIVERS


def choose_driver() -> str:
    drivers = [d for d in pyodbc.drivers() if "SQL Server" in d]
    for name in PREFERRED_DRIVERS:
        if name in drivers:
            return name
    raise RuntimeError(
        "No supported Microsoft SQL Server ODBC driver found. "
        f"Detected SQL-related drivers: {drivers}"
    )


def main() -> int:
    try:
        print(f"SQL Server target: {SQL_SERVER}")
        print(f"Database target  : {DATABASE}")

        driver = choose_driver()
        print(f"Using ODBC driver : {driver}")

        conn_str = (
            f"DRIVER={{{driver}}};"
            f"SERVER={SQL_SERVER};"
            f"DATABASE={DATABASE};"
            "Trusted_Connection=yes;"
            "Encrypt=yes;"
            "TrustServerCertificate=yes;"
            "Connection Timeout=10;"
        )

        with pyodbc.connect(conn_str) as conn:
            cur = conn.cursor()
            cur.execute("""
                SELECT
                    DB_NAME() AS database_name,
                    SERVERPROPERTY('ServerName') AS server_name,
                    SERVERPROPERTY('ProductVersion') AS sql_version,
                    SERVERPROPERTY('ProductMajorVersion') AS major_version;
            """)
            row = cur.fetchone()

        print("\nSUCCESS")
        print(f"Server        : {row.server_name}")
        print(f"Database      : {row.database_name}")
        print(f"SQL Version   : {row.sql_version}")
        print(f"Major Version : {row.major_version}")

        if row.database_name != DATABASE:
            raise RuntimeError(
                f"Connected to {row.database_name}, not {DATABASE}."
            )

        return 0

    except Exception as exc:
        print("\nCONNECTION TEST FAILED")
        print(type(exc).__name__ + ":", exc)
        print("\nCheck:")
        print("1. SQL_SERVER in ril360_loader_config.py matches SSMS.")
        print("2. DATABASE is RIL360.")
        print("3. SQL Server is running.")
        print("4. Windows account can access RIL360.")
        print("5. ODBC Driver 17 or 18 is installed.")
        return 1


if __name__ == "__main__":
    sys.exit(main())
