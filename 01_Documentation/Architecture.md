# RIL 360 — Solution Architecture

## Purpose
This document describes the logical architecture of the full RIL 360 project and distinguishes it from the smaller public code release.

## Logical workflow
1. **Source material:** authorized financial, operating, market, and event information.
2. **Preparation and validation:** source review, normalization, period alignment, and quality checks.
3. **Python processing:** data preparation and staging workflows developed for the local project.
4. **SQL Server warehouse:** the RIL360 database, organized into staging (`stg`), warehouse (`dw`), and reporting (`mart`) layers.
5. **Power BI semantic model:** imported model tables, relationships, measures, and Power Query transformations.
6. **Power BI report:** seven pages covering executive, financial, operating, market, valuation, and quality analysis.

## Public-release boundary
The public repository currently contains selected SQL architecture scripts and Python connectivity utilities. It is not a complete deployment or data-loading package. The full report and semantic model remain outside the initial release pending data and asset review.
