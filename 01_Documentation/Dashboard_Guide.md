# RIL 360 — Power BI Dashboard Guide

## Report status

The seven-page Power BI report has been developed and validated locally in Power BI Desktop.

A separate synthetic demonstration environment has also been created and connected to SQL Server. The report successfully displays sample financial and analytical visuals using independently generated illustrative data.

**Important:** Synthetic demonstration values are not actual Reliance Industries results. The original analytical project and its source data remain separate.

The report is not yet published as a public Power BI Service report. Public release remains subject to semantic-model, data-exposure, source-licensing, and visual-resource reviews.

## Report pages

| Page | Analytical purpose |
|---|---|
| Executive Overview | High-level company performance |
| Annual Financial Performance | Long-term financial trends |
| Quarterly Performance & Segment Analysis | Quarterly results and segment movement |
| Business KPI Deep Dive | Operating indicators across business groups |
| Stock Market Performance | Share-price history and market context |
| Valuation & Earnings Events | Valuation measures and event context |
| Data Quality & Methodology | Validation status, source context, and definitions |

## Technical implementation

- Power BI report with seven pages.
- SQL Server analytical database connection.
- 19 model tables.
- 38 model relationships.
- 27 DAX measures.
- Power Query data connectivity and transformations.
- Separate synthetic SQL database for public demonstration testing.

## Public access checklist

Before publishing the report:

- Verify redistribution rights for every source and derived dataset.
- Ensure synthetic demonstration data is clearly labelled on relevant report pages.
- Inspect all model tables and columns, including hidden fields.
- Review measures, drill-through pages, tooltips, filters, and export behaviour.
- Remove local paths, credentials, and machine-specific connection settings.
- Confirm theme and visual-resource redistribution rights.
- Review Power BI tenant permissions and publication method.
- Test the published report as an anonymous viewer, if applicable.

## Publication policy

The original analytical report and its underlying source data must not be exposed through an unrestricted public link without completing the necessary reviews.

Screenshots and public demonstration resources will be added only after visual review and publication approval.
