# RIL 360 — Analytical Methodology

## Scope

The original project organizes annual financial, quarterly operating, business KPI, segment, market, valuation, and earnings-event information for exploratory business analysis.

## Analytical principles

- Preserve the reporting period and source context for every observation.
- Distinguish annual, quarterly, monthly, and event-level data.
- Keep official company disclosures distinct from secondary market-data compilations.
- Document unit conventions, period alignment, and per-share adjustments.
- Preserve unavailable or not-yet-observed values as missing; do not replace them with zero without an explicit business rule.
- Distinguish point-in-time metrics from flow metrics and ratios.
- Validate uniqueness at the declared grain before aggregation.
- Reconcile calculated ratios with reported values, allowing for documented rounding.
- Treat validation results as checks on the available extract, not proof that every source observation is error-free.

## Validation performed to date

Initial read-only checks have examined selected annual financial, quarterly KPI, valuation, and monthly market grains; selected null/completeness conditions; basic OHLC logical rules; and KPI source-key references.

Initial annual financial analysis has compared revenue, EBITDA, PAT, and reported ratios across ten fiscal-year records. Detailed financial-statement line extracts currently cover FY2021-22 through FY2025-26.

These are work-in-progress validation results. Final claims require source-document review, definition checks, and reconciliation with the Power BI report.

## Interpretation

Comparisons across periods should account for changes in reporting definitions, business composition, corporate actions, accounting treatment, and market-data coverage. Ratios and derived metrics should be interpreted using their documented numerator, denominator, units, date conventions, and aggregation rules.

Growth comparisons should state whether they are year-over-year, first-to-latest, or another comparison. Missing or undisclosed values must remain distinct from zero.

## Completion status

This document is a methodology framework. Add exact formulas, field definitions, adjustment details, and source-specific caveats only after verifying them against the final model and source register.
