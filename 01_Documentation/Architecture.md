# RIL 360 — Solution Architecture

## Purpose

This document describes the architecture of the original RIL 360 analytical project and distinguishes the complete private working environment from the selected public repository.

## Logical workflow

1. **Source material:** company financial disclosures, quarterly results, operating indicators, and reviewed market/benchmark references.
2. **Source review and preparation:** provenance capture, period alignment, unit review, normalization, and quality checks.
3. **Python workflows:** selected preparation, validation, and SQL Server connectivity tasks.
4. **SQL Server:** the `RIL360` database with staging (`stg`), warehouse (`dw`), and reporting (`mart`) layers.
5. **Power BI semantic model:** imported model tables, relationships, Power Query partitions, and DAX measures.
6. **Power BI report:** seven report pages covering executive, annual financial, market, quarterly/segment, business KPI, valuation/event, and methodology topics.

## Semantic model inventory

The latest static inspection of the original TMDL definition identified 19 model table definitions:
- 9 `dw` tables.
- 10 `mart` tables.

The same inspection identified 35 relationship definitions and 24 DAX measure declarations, including two debug measures. These are counts of definitions in the inspected files, not a statement that every relationship or measure has passed runtime validation. Older draft documentation contains different counts and must be reconciled before reuse.

## Public-release boundary

The public repository contains selected reviewed SQL architecture material, Python connectivity utilities, and documentation. It does not contain the original populated database, raw datasets, complete ETL, full report project, or all reporting views.

The original working environment and its source material remain separate. Only code and documentation that have been reviewed for sensitive information, third-party rights, and publication suitability should be added to the public repository.
