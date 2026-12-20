# RIL 360 — Power BI Dashboard Guide

## Report identity and status

The primary report described here is the **original RIL 360 Power BI report**, not the separate synthetic demonstration.

The original report definition contains seven pages. The report has been developed in Power BI Desktop. The current work is validating its data, measures, relationships, and visual interpretations before any public screenshots or interactive publication are considered final.

A seven-page definition confirms report structure; it does not by itself prove that every visual is correct or that all source data is approved for public display.

## Report pages

| Page | Analytical purpose |
|---|---|
| Executive Overview | High-level financial and operating context |
| Annual Financial Performance | Annual financial trends and comparisons |
| Stock Market Performance | Share-price history and benchmark context |
| Quarterly Performance & Segment Analysis | Quarterly results and segment movement |
| Business KPI Deep Dive | Operating indicators across business groups |
| Valuation & Earnings Events | Valuation measures and event context |
| Data Quality & Methodology | Validation status, source context, and definitions |

## Static model inventory

The latest static TMDL inspection identified:
- 19 model table definitions.
- 35 relationship definitions.
- 24 DAX measure declarations, including two debug measures.

These counts should be reconciled with runtime Power BI metadata and earlier project documentation before being used as final performance claims.

## Validation checklist

Before describing the report as fully validated:
- Reconcile model table, relationship, and measure counts.
- Test each relationship's cardinality, active state, and filter direction against the intended data grain.
- Test measures under relevant date, business, segment, and metric filters.
- Check metric units and aggregation rules, especially point-in-time versus flow measures.
- Review latest-period logic and hard-coded fiscal-year references.
- Reconcile report visuals with SQL query results.
- Review source lineage and missing/not-disclosed observations.
- Inspect tooltips, drill-through, filters, export behaviour, and hidden model fields.
- Review screenshots for source restrictions and sensitive information.

## Public access policy

No unrestricted public interactive report or original-data screenshots should be published until source permissions, derived-output rights, semantic-model exposure, and visual-resource rights have been reviewed. Hiding fields in Power BI is not a data-security control.
