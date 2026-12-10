# Data Sources, Provenance, and Licensing

## Project data overview

RIL 360 combines company financial disclosures, quarterly operating indicators, business-segment KPIs, historical market observations, and a NIFTY 50 benchmark for analytical comparison.

The market-performance analysis currently covers **April 2021 to June 2026**, representing 63 monthly observations for Reliance Industries and 63 monthly observations for the NIFTY 50 benchmark.

## Market-data coverage

| Dataset | Source IDs | Period | Records | Source type |
|---|---|---|---:|---|
| Reliance monthly market data | SPA_RIL_2021 to SPA_RIL_2026 | Apr 2021–Jun 2026 | 63 | Secondary |
| NIFTY 50 monthly benchmark | AMS_NSEI_HIST_RETURNS | Apr 2021–Jun 2026 | 63 | Secondary |

Reliance monthly record distribution:

| Year | Monthly records |
|---|---:|
| 2021 (April–December) | 9 |
| 2022 | 12 |
| 2023 | 12 |
| 2024 | 12 |
| 2025 | 12 |
| 2026 (January–June) | 6 |
| **Total** | **63** |

The SQL staging and warehouse checks returned matching Reliance record counts and date coverage. The warehouse also contains 63 NIFTY 50 observations over the same period.

These checks establish record counts and date coverage; they do not independently certify the accuracy of every market observation.

## Source register and provenance

| Source | Use in project | Provenance |
|---|---|---|
| Reliance Industries annual reports and financial highlights | Annual financial analysis | Primary company disclosures |
| Reliance quarterly results and presentations | Quarterly and segment analysis | Primary company disclosures |
| Reliance earnings announcements | Earnings-event context | Primary company disclosures |
| StockPriceArchive | Historical Reliance monthly prices | Secondary compiled series referencing BSE/NSE |
| Amsflow historical returns | NIFTY 50 monthly benchmark | Secondary source |
| NSE historical price-and-volume page | Primary-source reference for market data | NSE India |

### Market-data source references

- StockPriceArchive: https://stockpricearchive.com/yearly-data/RELIANCE/
- Amsflow NIFTY 50 historical returns: https://amsflow.com/data-reports/historical-returns/NSEI
- NSE historical price and volume data: https://www.nseindia.com/historical/price-and-volume-data-per-security
- Reliance financial reporting: https://www.ril.com/investors/financial-reporting

## Licensing and publication status

Public accessibility of a webpage or dataset does not automatically grant permission to redistribute its data or publish derived representations.

| Source or asset | Current status | Publication treatment |
|---|---|---|
| Amsflow NIFTY 50 data | Published terms identify CC BY-NC-ND restrictions | Do not redistribute or publish interactive data representations unless permitted or written permission is obtained |
| StockPriceArchive Reliance data | Permission clarification requested; response pending | Keep public data use on hold pending confirmation |
| NSE historical data | Primary-source reference identified; applicable data-use terms still require review | Do not assume unrestricted redistribution |
| Reliance company disclosures | Official primary sources identified | Attribute sources and review applicable document terms |
| Fluent2 Power BI theme resource | Specific redistribution rights not confirmed | Keep the theme resource out of the public release pending review |

The project does not include raw, intermediate, or validated source datasets in the public GitHub repository.

If a source does not permit redistribution or the intended public dashboard use, an appropriately licensed alternative must be used for the public version. The private development analysis may retain its documented source history.

## Data preparation and analytical conventions

The project uses a staging and warehouse workflow:

- `stg.ril_market_monthly` stores monthly Reliance market observations and source metadata.
- `dw.fact_market_monthly` stores the corresponding warehouse observations, including date keys, security keys, returns, data flags, and source keys.
- `dw.dim_source` maintains source identifiers and provenance information.

The project distinguishes reported returns from calculated month-over-month returns. Source notes and data flags are retained to support traceability and review.

## Publication rules

1. Keep raw, intermediate, and validated workbooks out of the public repository unless redistribution rights are confirmed.
2. Record source name, publisher, URL, reporting period, and applicable terms.
3. Distinguish official company disclosures from secondary data compilations.
4. Document adjustments, transformations, and calculation conventions.
5. Do not publish credentials, local paths, confidential information, or personal data.
6. Review the complete Power BI semantic model before enabling anonymous/public report access.
7. Do not treat hidden fields or summarized visual exports as data-security controls.
8. Obtain permission or use appropriately licensed alternatives where required.

## Current public-release status

The GitHub repository contains selected reviewed code and documentation, not the complete populated database or report deployment package.

The Power BI report has seven locally validated pages. Public dashboard hosting remains pending data-rights, model-exposure, theme-resource, and publication-permission checks.

This document records the source coverage and review status established during project validation. Update it when permissions are confirmed or sources are replaced.

## Disclaimer

RIL 360 is an independent educational and portfolio project. It is not affiliated with or endorsed by Reliance Industries Limited. It is not investment research or a recommendation to buy or sell securities.
