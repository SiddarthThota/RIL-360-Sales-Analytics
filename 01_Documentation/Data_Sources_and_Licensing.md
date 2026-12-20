# Data Sources, Provenance, and Licensing

## Project data overview

The original RIL 360 analytical work includes annual financial disclosures, quarterly operating indicators, business-segment information, valuation measures, earnings-event context, and monthly market observations.

The original project maintains source identifiers and source metadata in its SQL Server model. The source register and applicable terms must be checked before any dataset, derived output, screenshot, or interactive representation is made public.

## Source categories

| Source category | Intended analytical use | Review requirement |
|---|---|---|
| Reliance Industries annual reports and financial highlights | Annual financial analysis | Attribute the source and review document/data-use terms |
| Reliance quarterly results and presentations | Quarterly and segment analysis | Attribute the source and verify period/metric definitions |
| Reliance earnings announcements | Earnings-event context | Attribute the source and verify event dates and definitions |
| StockPriceArchive | Historical Reliance market observations | Permission clarification was requested; public use remains on hold pending confirmation |
| Amsflow historical returns | NIFTY 50 benchmark observations | Published terms were previously identified as CC BY-NC-ND; do not redistribute or publish derived representations unless the intended use is permitted or written permission is obtained |
| NSE historical price-and-volume resources | Primary-source market reference | Review applicable NSE terms; do not assume unrestricted redistribution |
| Fluent2 Power BI theme resource | Report styling | Redistribution rights have not been confirmed; do not include the resource until reviewed |

## Provenance principles

For every source, record where available:
- Publisher or source name.
- Source URL and document title.
- Reporting period and publication date.
- Retrieval date.
- Source identifier and page/table reference.
- Unit and definition used.
- Transformations, adjustments, and calculation conventions.
- Applicable licence or terms and publication-review status.

Source-key referential integrity confirms that a fact row points to a source-dimension key; it does not independently verify the source's accuracy, accessibility, or redistribution rights.

## Publication boundary

Public accessibility of a webpage or dataset does not automatically grant permission to redistribute its data or derived representations.

Until the relevant rights are confirmed:
1. Keep raw, intermediate, and validated research datasets out of the public repository.
2. Do not publish populated database backups or extracts.
3. Do not publish screenshots or detailed derived values where source terms may restrict that use.
4. Keep private connection settings, credentials, local paths, and personal information out of the repository.
5. Use an appropriately licensed alternative or obtain permission for any source that cannot be used in the intended public portfolio.
6. Review the Power BI semantic model and export behaviour before any public report sharing.

## Current status

The original project is the primary analytical project. Some third-party market-data permissions and asset rights remain unconfirmed. This repository therefore publishes selected reviewed code and documentation rather than the original source datasets or complete report deployment package.

Update this register only when permission evidence, source terms, or source selection changes. Do not describe an item as cleared unless the intended publication use has actually been reviewed.

## Disclaimer

RIL 360 is an independent educational and portfolio project. It is not affiliated with or endorsed by Reliance Industries Limited. It is not investment research or a recommendation to buy or sell securities.
