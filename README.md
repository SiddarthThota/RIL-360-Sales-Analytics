# RIL 360 — Reliance Industries Sales & Financial Analytics

**An end-to-end business intelligence and financial analytics project built with SQL Server, Python, Power BI, Power Query, and DAX.**

> **Project direction:** The original RIL 360 analytical project is the primary project. The public repository documents its architecture, analytical workflow, validation approach, and approved portfolio materials. It does not contain the original populated database or source datasets.

## Overview

RIL 360 is an independent analytics project focused on organizing and examining Reliance Industries-related financial, operating, segment, valuation, and market information. The original working environment uses SQL Server as its data platform, Python for selected preparation and connectivity workflows, and Power BI for semantic modelling and reporting.

The project is designed to demonstrate an end-to-end analytics workflow:

1. Identify and document source material and reporting periods.
2. Prepare and validate structured data.
3. Load and organize data in SQL Server staging, warehouse, and reporting layers.
4. Build a Power BI semantic model with dimensions, facts, relationships, and DAX measures.
5. Analyze annual financial performance, quarterly business KPIs, segments, market context, and valuation.
6. Document data-quality checks, limitations, and evidence behind business interpretations.

## Original project scope

The original Power BI report definition contains seven pages:

| Page | Analytical focus |
|---|---|
| Executive Overview | High-level financial and operating context |
| Annual Financial Performance | Multi-year financial performance |
| Stock Market Performance | Monthly market history and benchmark context |
| Quarterly Performance & Segment Analysis | Quarterly and segment-level analysis |
| Business KPI Deep Dive | Operating indicators by business and metric |
| Valuation & Earnings Events | Valuation indicators and event context |
| Data Quality & Methodology | Source traceability, validation, and definitions |

### Model inventory — inspected, not a claim of full visual validation

The latest static TMDL inspection identified:
- 19 semantic-model table definitions (9 `dw` tables and 10 `mart` tables).
- 38 relationship definitions in the inspected TMDL file.
- 24 DAX measure declarations, including two debug measures.
- Seven report page definitions.

These are static definition counts. They should not be interpreted as proof that every relationship, measure, or visual has passed runtime validation. Earlier project notes and portfolio drafts used different counts; the latest inspection counts above supersede those earlier draft figures pending reconciliation.

## Analytical work completed to date

The original SQL Server database has undergone initial read-only checks, including:
- Annual financial record completeness checks.
- Duplicate-grain checks for selected annual, quarterly KPI, valuation, and monthly market datasets.
- Basic OHLC logical checks for monthly market records.
- KPI source-key referential checks.
- Review of reported and undisclosed quarterly KPI observations.
- Initial annual financial trend and ratio comparisons.

Initial analyses have examined reported quarterly business indicators and ten annual financial summary periods. Detailed annual financial-statement line extracts currently cover FY2021-22 through FY2025-26. Findings remain subject to source-document, definition, comparability, and licensing review before publication.

## Technology

| Layer | Technology | Role |
|---|---|---|
| Data platform | Microsoft SQL Server | Staging, warehouse, and reporting objects |
| Preparation | Python | Selected preparation and database connectivity workflows |
| Transformation | Power Query | Power BI data ingestion and transformation |
| Semantic model | Power BI | Relationships and analytical model |
| Calculations | DAX | Measures and KPI calculations |
| Version control | Git and GitHub | Reviewed code and documentation |

## Solution architecture

```text
Company disclosures and other reviewed source material
                         |
                         v
          Source review and data preparation
                         |
                         v
                Python workflows
                         |
                         v
                  SQL Server
             +-----------+-----------+
             |           |           |
            stg         dw          mart
             |           |           |
             +-----------+-----------+
                         |
                         v
              Power BI semantic model
                         |
                         v
                 DAX and visuals
                         |
                         v
             Business analysis and QA
```

The complete original working environment is maintained separately from this public repository. The public repository is a selected portfolio release, not a complete one-command reproduction package.

## Repository contents

- `01_Documentation/` — architecture, methodology, source provenance, dashboard guide, and reproduction notes.
- `04_SQL/` — selected SQL architecture/schema material.
- `06_Python/` — reviewed Python connectivity utilities and configuration template.
- `05_Previews/` - preview publication notes and guidance.
- `07_Dashboard_Previews/` - seven original Power BI dashboard page screenshots.

## Project documentation

- [Solution Architecture](01_Documentation/Architecture.md)
- [Dashboard Guide](01_Documentation/Dashboard_Guide.md)
- [Analytical Methodology](01_Documentation/Methodology.md)
- [Data Sources and Licensing](01_Documentation/Data_Sources_and_Licensing.md)
- [Reproduction and Setup Guide](01_Documentation/Reproduction_Guide.md)
- [Dashboard Preview Status](05_Previews/README.md)
- [Seven-Page Dashboard Gallery](07_Dashboard_Previews/README.md)

## Data provenance, licensing, and publication boundary

The original analytical work used company disclosures and third-party market-data references. Source access, attribution, and redistribution are separate questions. Public availability does not automatically grant permission to redistribute raw data, derived datasets, screenshots, or interactive representations.

Some third-party market-data permissions and asset redistribution rights remain unconfirmed. Therefore:
- Original source files, populated database exports, and raw or validated datasets are not included.
- Seven original-data dashboard screenshots are currently visible in `07_Dashboard_Previews`; third-party redistribution rights remain unconfirmed.
- No credentials, connection secrets, local machine paths, or private backups belong in this repository.
- The repository does not claim that all original source data is cleared for public redistribution.

See [Data Sources, Provenance, and Licensing](01_Documentation/Data_Sources_and_Licensing.md).

## Local setup and limitations

The repository includes selected SQL architecture and a Python SQL Server connectivity test. It does not include the complete source datasets, populated database, full ETL implementation, all reporting views, or the complete Power BI project.

A clone alone will not reproduce the original report. Reproduction requires access to the original project artifacts and source material that the user is authorized to use.

Before running any SQL script, inspect its contents and use an isolated development database with appropriate backups.

## Project status

The original project is undergoing analytical and technical validation. Current work includes:
- Reviewing SQL object definitions and data grains.
- Validating KPI and annual financial extracts.
- Checking financial ratios against underlying values.
- Reviewing detailed financial statement lines.
- Reconciling model definitions and earlier documentation claims.
- Reviewing source permissions and public-release eligibility.

The report's seven-page structure is confirmed from the project definition; full visual, DAX, relationship, and source validation remains in progress.

## Disclaimer

RIL 360 is an independent educational and portfolio project. It is not affiliated with, endorsed by, or sponsored by Reliance Industries Limited. Company names and marks belong to their respective owners. This project is not investment research and does not constitute a recommendation to buy or sell securities.
