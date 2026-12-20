/*
===============================================================================
RIL 360 — Phase 4.1
SQL Database Architecture & Schema Design
Target dialect: Microsoft SQL Server / T-SQL
Purpose: Warehouse design only. No production data loads in this module.
===============================================================================
*/

-- ============================================================================
-- 0A. CREATE / SELECT THE RIL360 DATABASE
-- ============================================================================
IF DB_ID(N'RIL360') IS NULL
BEGIN
    THROW 50000,
        'Database RIL360 does not exist. Create it explicitly before running this schema script.',
        1;
END
GO

USE RIL360;
GO
-- ============================================================================
-- 0. DATABASE / SCHEMA ORGANISATION
-- ============================================================================
-- Recommended logical schemas:
--   stg = source-aligned staging tables
--   dw  = conformed dimensions + facts
--   mart = Power BI / analyst-facing views
--   audit = data-quality + ETL audit objects
--
-- Create the database outside this script according to your local environment.
-- Example:
-- CREATE DATABASE RIL360;
-- GO
-- USE RIL360;
-- GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'stg') EXEC('CREATE SCHEMA stg');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'dw') EXEC('CREATE SCHEMA dw');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'mart') EXEC('CREATE SCHEMA mart');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'audit') EXEC('CREATE SCHEMA audit');
GO

-- ============================================================================
-- 1. DIMENSIONS
-- ============================================================================

CREATE TABLE dw.dim_date (
    date_key            INT             NOT NULL PRIMARY KEY,   -- YYYYMMDD
    calendar_date       DATE            NOT NULL UNIQUE,
    calendar_year       SMALLINT        NOT NULL,
    calendar_month      TINYINT         NOT NULL,
    month_name          VARCHAR(12)     NOT NULL,
    month_key           INT             NOT NULL,               -- YYYYMM
    calendar_quarter    TINYINT         NOT NULL,
    calendar_quarter_name VARCHAR(8)    NOT NULL,
    fiscal_year         VARCHAR(9)      NOT NULL,               -- FY2025-26
    fiscal_year_short   VARCHAR(8)      NOT NULL,               -- FY26
    fiscal_quarter      TINYINT         NOT NULL,
    fiscal_quarter_name VARCHAR(12)     NOT NULL,               -- Q1 FY26
    fiscal_year_quarter_key INT         NOT NULL                -- repeats for dates in the same fiscal quarter
);

CREATE TABLE dw.dim_business (
    business_key        INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    business_code       VARCHAR(30)     NOT NULL UNIQUE,
    business_name       VARCHAR(100)    NOT NULL,
    business_group      VARCHAR(100)    NULL,
    is_active           BIT             NOT NULL DEFAULT 1
);

CREATE TABLE dw.dim_segment (
    segment_key         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    segment_code        VARCHAR(30)     NOT NULL UNIQUE,
    segment_name        VARCHAR(100)    NOT NULL,
    segment_type        VARCHAR(50)     NULL,
    reporting_scope     VARCHAR(100)    NULL,
    is_active           BIT             NOT NULL DEFAULT 1
);

CREATE TABLE dw.dim_metric (
    metric_key          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    metric_code         VARCHAR(80)     NOT NULL UNIQUE,
    metric_name         VARCHAR(150)    NOT NULL,
    metric_category     VARCHAR(50)     NOT NULL,  -- Financial / KPI / Market / Risk
    default_unit        VARCHAR(40)     NULL,
    metric_type         VARCHAR(30)     NULL,      -- Flow / Point-in-time / Ratio
    description         VARCHAR(500)    NULL,
    powerbi_display_group VARCHAR(100)  NULL
);

CREATE TABLE dw.dim_statement_line (
    statement_line_key  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    statement_type      VARCHAR(30)     NOT NULL,   -- P&L / Balance Sheet / Cash Flow
    line_item_code      VARCHAR(100)    NOT NULL,
    line_item_name      VARCHAR(200)    NOT NULL,
    statement_section   VARCHAR(100)    NULL,
    classification      VARCHAR(100)    NULL,
    UNIQUE(statement_type, line_item_code)
);

CREATE TABLE dw.dim_security (
    security_key        INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    security_code       VARCHAR(30)     NOT NULL UNIQUE,        -- RELIANCE / NIFTY50
    security_name       VARCHAR(100)    NOT NULL,
    security_type       VARCHAR(30)     NOT NULL,               -- Equity / Index
    exchange_code       VARCHAR(30)     NULL,
    currency_code       CHAR(3)         NOT NULL DEFAULT 'INR',
    benchmark_flag      BIT             NOT NULL DEFAULT 0
);

CREATE TABLE dw.dim_event (
    event_key           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    event_id            VARCHAR(30)     NOT NULL UNIQUE,
    event_type          VARCHAR(60)     NOT NULL,
    event_name          VARCHAR(150)    NULL,
    event_date          DATE            NOT NULL,
    quarter_label       VARCHAR(20)     NULL,
    announcement_date   DATE            NULL,
    presentation_date   DATE            NULL,
    source_id           VARCHAR(50)     NULL
);

CREATE TABLE dw.dim_source (
    source_key          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    source_id            VARCHAR(60)    NOT NULL UNIQUE,
    source_name          VARCHAR(200)    NOT NULL,
    source_type          VARCHAR(50)     NOT NULL,              -- Primary / Secondary
    source_url            VARCHAR(1000)   NULL,
    source_page           VARCHAR(50)     NULL,
    source_period         VARCHAR(50)     NULL,
    source_notes          VARCHAR(1000)   NULL
);
GO

-- ============================================================================
-- 2. CORE FACT TABLES
-- ============================================================================

/*
FACT GRAIN: one row per consolidated RIL fiscal year.
Purpose: fast executive reporting of core annual company financials.
*/
CREATE TABLE dw.fact_annual_financials (
    date_key                    INT             NOT NULL,
    revenue_cr                  DECIMAL(20,2)   NULL,
    total_income_cr             DECIMAL(20,2)   NULL,
    ebitda_cr                   DECIMAL(20,2)   NULL,
    depreciation_amortisation_cr DECIMAL(20,2)  NULL,
    exceptional_items_cr        DECIMAL(20,2)   NULL,
    pat_cr                      DECIMAL(20,2)   NULL,
    equity_dividend_pct         DECIMAL(12,4)   NULL,
    dividend_payout_cr          DECIMAL(20,2)   NULL,
    equity_share_capital_cr     DECIMAL(20,2)   NULL,
    net_worth_cr                DECIMAL(20,2)   NULL,
    gross_fixed_assets_cr       DECIMAL(20,2)   NULL,
    net_fixed_assets_cr         DECIMAL(20,2)   NULL,
    total_assets_cr             DECIMAL(20,2)   NULL,
    market_capitalisation_cr    DECIMAL(20,2)   NULL,
    eps_inr                     DECIMAL(18,4)   NULL,
    turnover_per_share_inr      DECIMAL(18,4)   NULL,
    book_value_per_share_inr    DECIMAL(18,4)   NULL,
    debt_equity_ratio           DECIMAL(18,6)   NULL,
    ebitda_gross_turnover_pct   DECIMAL(12,6)   NULL,
    net_profit_margin_pct       DECIMAL(12,6)   NULL,
    ronw_pct                    DECIMAL(12,6)   NULL,
    roce_pct                    DECIMAL(12,6)   NULL,
    source_key                  INT             NULL,
    CONSTRAINT pk_fact_annual_financials PRIMARY KEY (date_key),
    CONSTRAINT fk_faf_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_faf_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per fiscal year + segment.
 Purpose: annual business mix and segment performance.
 */
CREATE TABLE dw.fact_annual_segment_financials (
    date_key                        INT             NOT NULL,
    segment_key                    INT             NOT NULL,
    external_turnover_cr           DECIMAL(20,2)   NULL,
    inter_segment_turnover_cr       DECIMAL(20,2)   NULL,
    value_of_sales_services_cr      DECIMAL(20,2)   NULL,
    gst_recovered_cr                DECIMAL(20,2)   NULL,
    revenue_from_operations_cr      DECIMAL(20,2)   NULL,
    segment_result_ebit_cr          DECIMAL(20,2)   NULL,
    segment_assets_cr               DECIMAL(20,2)   NULL,
    segment_liabilities_cr          DECIMAL(20,2)   NULL,
    capex_cr                        DECIMAL(20,2)   NULL,
    depreciation_amortisation_cr    DECIMAL(20,2)   NULL,
    source_key                      INT             NULL,
    CONSTRAINT pk_fasf PRIMARY KEY (date_key, segment_key),
    CONSTRAINT fk_fasf_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fasf_segment FOREIGN KEY (segment_key) REFERENCES dw.dim_segment(segment_key),
    CONSTRAINT fk_fasf_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per fiscal-year + statement type + line item.
 Purpose: flexible P&L / balance-sheet / cash-flow analysis.
 */
CREATE TABLE dw.fact_financial_statement_line (
    date_key               INT             NOT NULL,
    statement_line_key     INT             NOT NULL,
    amount_cr              DECIMAL(20,2)   NULL,
    source_key              INT             NULL,
    notes                   VARCHAR(1000)   NULL,
    CONSTRAINT pk_ffsl PRIMARY KEY (date_key, statement_line_key),
    CONSTRAINT fk_ffsl_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_ffsl_line FOREIGN KEY (statement_line_key) REFERENCES dw.dim_statement_line(statement_line_key),
    CONSTRAINT fk_ffsl_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per fiscal quarter for consolidated RIL.
 */
CREATE TABLE dw.fact_quarterly_financials (
    date_key                   INT             NOT NULL,        -- quarter-end date
    gross_revenue_cr           DECIMAL(20,2)   NULL,
    ebitda_cr                  DECIMAL(20,2)   NULL,
    ebitda_margin_pct          DECIMAL(12,6)   NULL,
    pat_reported_cr            DECIMAL(20,2)   NULL,
    oneoff_adjustment_cr       DECIMAL(20,2)   NULL,
    pat_adjusted_cr            DECIMAL(20,2)   NULL,
    finance_cost_cr            DECIMAL(20,2)   NULL,
    depreciation_cr            DECIMAL(20,2)   NULL,
    pbt_cr                     DECIMAL(20,2)   NULL,
    tax_cr                     DECIMAL(20,2)   NULL,
    source_key                 INT             NULL,
    comparability_notes        VARCHAR(1500)   NULL,
    CONSTRAINT pk_fqf PRIMARY KEY (date_key),
    CONSTRAINT fk_fqf_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fqf_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per quarter + segment.
 */
CREATE TABLE dw.fact_quarterly_segment_financials (
    date_key                       INT             NOT NULL,
    segment_key                    INT             NOT NULL,
    gross_value_sales_services_cr  DECIMAL(20,2)   NULL,
    ebitda_cr                      DECIMAL(20,2)   NULL,
    ebit_cr                        DECIMAL(20,2)   NULL,
    segment_assets_cr              DECIMAL(20,2)   NULL,
    segment_liabilities_cr         DECIMAL(20,2)   NULL,
    is_point_in_time               BIT             NOT NULL DEFAULT 0,
    source_key                     INT             NULL,
    notes                          VARCHAR(1000)   NULL,
    CONSTRAINT pk_fqsf PRIMARY KEY (date_key, segment_key),
    CONSTRAINT fk_fqsf_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fqsf_segment FOREIGN KEY (segment_key) REFERENCES dw.dim_segment(segment_key),
    CONSTRAINT fk_fqsf_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per quarter + business + KPI.
 This is intentionally long-form to support flexible Power BI slicers.
 */
CREATE TABLE dw.fact_business_kpi (
    date_key               INT             NOT NULL,
    business_key           INT             NOT NULL,
    metric_key             INT             NOT NULL,
    kpi_value              DECIMAL(24,8)   NULL,
    unit_of_measure        VARCHAR(60)     NULL,
    metric_type            VARCHAR(30)     NULL,
    data_status            VARCHAR(30)     NULL,
    is_approximate         BIT             NOT NULL DEFAULT 0,
    source_key             INT             NULL,
    notes                  VARCHAR(1500)   NULL,
    CONSTRAINT pk_fbk PRIMARY KEY (date_key, business_key, metric_key),
    CONSTRAINT fk_fbk_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fbk_business FOREIGN KEY (business_key) REFERENCES dw.dim_business(business_key),
    CONSTRAINT fk_fbk_metric FOREIGN KEY (metric_key) REFERENCES dw.dim_metric(metric_key),
    CONSTRAINT fk_fbk_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per month + security.
 */
CREATE TABLE dw.fact_market_monthly (
    date_key                    INT             NOT NULL,
    security_key               INT             NOT NULL,
    close_value                DECIMAL(20,6)   NULL,
    high_value                 DECIMAL(20,6)   NULL,
    low_value                  DECIMAL(20,6)   NULL,
    published_return_pct       DECIMAL(14,8)   NULL,
    calculated_return_pct      DECIMAL(14,8)   NULL,
    data_flag                  VARCHAR(30)     NULL,
    source_key                 INT             NULL,
    notes                      VARCHAR(1000)   NULL,
    CONSTRAINT pk_fmm PRIMARY KEY (date_key, security_key),
    CONSTRAINT fk_fmm_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fmm_security FOREIGN KEY (security_key) REFERENCES dw.dim_security(security_key),
    CONSTRAINT fk_fmm_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per RIL fiscal year valuation snapshot.
 */
CREATE TABLE dw.fact_valuation_annual (
    date_key                     INT             NOT NULL,
    security_key                 INT             NOT NULL,
    market_source_close_inr      DECIMAL(20,6)   NULL,
    bonus_adjustment_factor      DECIMAL(12,6)   NULL,
    valuation_close_inr          DECIMAL(20,6)   NULL,
    reported_market_cap_cr       DECIMAL(20,2)   NULL,
    implied_market_cap_cr        DECIMAL(20,2)   NULL,
    market_cap_discrepancy_pct   DECIMAL(14,8)   NULL,
    pat_cr                       DECIMAL(20,2)   NULL,
    ebitda_cr                    DECIMAL(20,2)   NULL,
    net_debt_cr                  DECIMAL(20,2)   NULL,
    net_worth_cr                 DECIMAL(20,2)   NULL,
    eps_inr                      DECIMAL(18,6)   NULL,
    bvps_inr                     DECIMAL(18,6)   NULL,
    pe_ratio                     DECIMAL(18,6)   NULL,
    pb_ratio                     DECIMAL(18,6)   NULL,
    enterprise_value_cr          DECIMAL(20,2)   NULL,
    ev_ebitda                    DECIMAL(18,6)   NULL,
    earnings_yield_pct           DECIMAL(14,8)   NULL,
    price_to_eps                 DECIMAL(18,6)   NULL,
    price_to_bvps                DECIMAL(18,6)   NULL,
    valuation_basis              VARCHAR(100)    NULL,
    source_key                   INT             NULL,
    notes                        VARCHAR(1500)   NULL,
    CONSTRAINT pk_fva PRIMARY KEY (date_key, security_key),
    CONSTRAINT fk_fva_date FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
    CONSTRAINT fk_fva_security FOREIGN KEY (security_key) REFERENCES dw.dim_security(security_key),
    CONSTRAINT fk_fva_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per earnings event.
 */
CREATE TABLE dw.fact_earnings_event (
    event_key                    INT             NOT NULL PRIMARY KEY,
    revenue_cr                   DECIMAL(20,2)   NULL,
    ebitda_reported_cr           DECIMAL(20,2)   NULL,
    ebitda_recurring_cr          DECIMAL(20,2)   NULL,
    pat_reported_associates_cr   DECIMAL(20,2)   NULL,
    pat_recurring_cr              DECIMAL(20,2)  NULL,
    revenue_yoy_pct              DECIMAL(14,8)   NULL,
    recurring_ebitda_yoy_pct     DECIMAL(14,8)   NULL,
    recurring_pat_yoy_pct        DECIMAL(14,8)   NULL,
    special_event                VARCHAR(1000)   NULL,
    comparability_notes          VARCHAR(1500)   NULL,
    source_key                   INT             NULL,
    CONSTRAINT fk_fee_event FOREIGN KEY (event_key) REFERENCES dw.dim_event(event_key),
    CONSTRAINT fk_fee_source FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
);

 /*
 FACT GRAIN: one row per earnings event with monthly market context.
 */
CREATE TABLE dw.fact_earnings_market_link (
    event_key                        INT             NOT NULL PRIMARY KEY,
    pre_event_month_key              INT             NULL,
    post_event_month_key             INT             NULL,
    ril_pre_event_return_pct         DECIMAL(14,8)   NULL,
    nifty_pre_event_return_pct       DECIMAL(14,8)   NULL,
    pre_event_excess_return_pct     DECIMAL(14,8)   NULL,
    ril_event_month_return_pct       DECIMAL(14,8)   NULL,
    nifty_event_month_return_pct     DECIMAL(14,8)   NULL,
    event_month_excess_return_pct   DECIMAL(14,8)   NULL,
    ril_post_event_return_pct        DECIMAL(14,8)   NULL,
    nifty_post_event_return_pct      DECIMAL(14,8)   NULL,
    post_event_excess_return_pct    DECIMAL(14,8)   NULL,
    event_month_ril_close_inr        DECIMAL(20,6)   NULL,
    event_month_nifty_close          DECIMAL(20,6)   NULL,
    market_data_cutoff               DATE            NULL,
    interpretation_note              VARCHAR(1000)   NULL,
    CONSTRAINT fk_feml_event FOREIGN KEY (event_key) REFERENCES dw.dim_event(event_key)
);
GO

-- ============================================================================
-- 3. STAGING TABLES
-- ============================================================================
-- Staging mirrors the source workbooks as closely as practical.
-- Do not expose stg tables directly to Power BI.

CREATE TABLE stg.annual_financials (
    financial_year VARCHAR(20) NULL,
    revenue_cr DECIMAL(20,2) NULL,
    total_income_cr DECIMAL(20,2) NULL,
    ebitda_cr DECIMAL(20,2) NULL,
    depreciation_amortisation_cr DECIMAL(20,2) NULL,
    exceptional_items_cr DECIMAL(20,2) NULL,
    pat_cr DECIMAL(20,2) NULL,
    equity_dividend_pct DECIMAL(12,4) NULL,
    dividend_payout_cr DECIMAL(20,2) NULL,
    equity_share_capital_cr DECIMAL(20,2) NULL,
    net_worth_cr DECIMAL(20,2) NULL,
    gross_fixed_assets_cr DECIMAL(20,2) NULL,
    net_fixed_assets_cr DECIMAL(20,2) NULL,
    total_assets_cr DECIMAL(20,2) NULL,
    market_capitalisation_cr DECIMAL(20,2) NULL,
    eps_inr DECIMAL(18,6) NULL,
    turnover_per_share_inr DECIMAL(18,6) NULL,
    book_value_per_share_inr DECIMAL(18,6) NULL,
    debt_equity_ratio DECIMAL(18,8) NULL,
    ebitda_gross_turnover_pct DECIMAL(14,8) NULL,
    net_profit_margin_pct DECIMAL(14,8) NULL,
    ronw_pct DECIMAL(14,8) NULL,
    roce_pct DECIMAL(14,8) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.financial_performance (
    financial_year VARCHAR(20) NULL,
    scope_name VARCHAR(100) NULL,
    metric_name VARCHAR(150) NULL,
    metric_value DECIMAL(24,8) NULL,
    unit_name NVARCHAR(60) NULL,
    reported_yoy_change DECIMAL(14,8) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.business_operating_kpis (
    financial_year VARCHAR(20) NULL,
    metric_name VARCHAR(150) NULL,
    metric_value DECIMAL(24,8) NULL,
    unit_name NVARCHAR(60) NULL,
    is_approximate BIT NULL,
    reported_yoy_change DECIMAL(14,8) NULL,
    metric_definition VARCHAR(500) NULL,
    business_name VARCHAR(100) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);


/*
STAGING FOR DS11 — annual segment / reporting data.
*/
CREATE TABLE stg.annual_segment_financials (
    financial_year VARCHAR(20) NULL,
    reporting_segment VARCHAR(100) NULL,
    external_turnover_cr DECIMAL(20,2) NULL,
    inter_segment_turnover_cr DECIMAL(20,2) NULL,
    value_of_sales_services_cr DECIMAL(20,2) NULL,
    gst_recovered_cr DECIMAL(20,2) NULL,
    revenue_from_operations_cr DECIMAL(20,2) NULL,
    segment_result_ebit_cr DECIMAL(20,2) NULL,
    segment_assets_cr DECIMAL(20,2) NULL,
    segment_liabilities_cr DECIMAL(20,2) NULL,
    capex_cr DECIMAL(20,2) NULL,
    depreciation_amortisation_cr DECIMAL(20,2) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    segment_type VARCHAR(80) NULL,
    data_scope VARCHAR(80) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.balance_sheet (
    financial_year_end DATE NULL,
    line_item VARCHAR(200) NULL,
    amount_cr DECIMAL(20,2) NULL,
    classification VARCHAR(100) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.profit_loss (
    financial_year VARCHAR(20) NULL,
    line_item VARCHAR(200) NULL,
    amount_cr DECIMAL(20,2) NULL,
    statement_section VARCHAR(100) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.cash_flow (
    financial_year VARCHAR(20) NULL,
    cash_flow_section VARCHAR(100) NULL,
    line_item VARCHAR(200) NULL,
    amount_cr DECIMAL(20,2) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.quarterly_financials (
    quarter_label VARCHAR(20) NULL,
    period_end DATE NULL,
    source_id VARCHAR(60) NULL,
    gross_revenue_cr DECIMAL(20,2) NULL,
    ebitda_cr DECIMAL(20,2) NULL,
    ebitda_margin_pct DECIMAL(14,8) NULL,
    pat_reported_cr DECIMAL(20,2) NULL,
    oneoff_adjustment_cr DECIMAL(20,2) NULL,
    pat_adjusted_cr DECIMAL(20,2) NULL,
    finance_cost_cr DECIMAL(20,2) NULL,
    depreciation_cr DECIMAL(20,2) NULL,
    pbt_cr DECIMAL(20,2) NULL,
    tax_cr DECIMAL(20,2) NULL,
    comparability_notes VARCHAR(1500) NULL
);

CREATE TABLE stg.quarterly_segment_financials (
    quarter_label VARCHAR(20) NULL,
    period_end DATE NULL,
    segment_name VARCHAR(100) NULL,
    gross_value_sales_services_cr DECIMAL(20,2) NULL,
    ebitda_cr DECIMAL(20,2) NULL,
    ebit_cr DECIMAL(20,2) NULL,
    segment_assets_cr DECIMAL(20,2) NULL,
    segment_liabilities_cr DECIMAL(20,2) NULL,
    is_point_in_time BIT NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.quarterly_business_kpis (
    quarter_label VARCHAR(20) NULL,
    period_end DATE NULL,
    business_name VARCHAR(100) NULL,
    kpi_name VARCHAR(150) NULL,
    kpi_value DECIMAL(24,8) NULL,
    unit_name NVARCHAR(60) NULL,
    metric_type VARCHAR(30) NULL,
    data_status VARCHAR(30) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.ril_market_monthly (
    month_end DATE NULL,
    calendar_year SMALLINT NULL,
    month_name VARCHAR(12) NULL,
    month_key VARCHAR(10) NULL,
    fiscal_year VARCHAR(12) NULL,
    fiscal_quarter VARCHAR(12) NULL,
    close_inr DECIMAL(20,6) NULL,
    monthly_high_inr DECIMAL(20,6) NULL,
    monthly_low_inr DECIMAL(20,6) NULL,
    reported_monthly_change_pct DECIMAL(14,8) NULL,
    calculated_mom_return_pct DECIMAL(14,8) NULL,
    data_flag VARCHAR(30) NULL,
    source_id VARCHAR(60) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.nifty50_monthly (
    month_end DATE NULL,
    calendar_year SMALLINT NULL,
    month_name VARCHAR(12) NULL,
    month_key VARCHAR(10) NULL,
    fiscal_year VARCHAR(12) NULL,
    fiscal_quarter VARCHAR(12) NULL,
    nifty50_close_points DECIMAL(20,6) NULL,
    published_monthly_return_pct DECIMAL(14,8) NULL,
    calculated_mom_return_pct DECIMAL(14,8) NULL,
    data_flag VARCHAR(30) NULL,
    benchmark_code VARCHAR(30) NULL,
    source_id VARCHAR(60) NULL,
    source_url VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.valuation_historical (
    financial_year VARCHAR(20) NULL,
    fy_end DATE NULL,
    market_source_close_inr DECIMAL(20,6) NULL,
    bonus_adjustment_factor DECIMAL(12,6) NULL,
    valuation_close_inr DECIMAL(20,6) NULL,
    equity_share_capital_cr DECIMAL(20,2) NULL,
    shares_outstanding_cr DECIMAL(20,6) NULL,
    reported_market_cap_cr DECIMAL(20,2) NULL,
    implied_market_cap_cr DECIMAL(20,2) NULL,
    market_cap_discrepancy_pct DECIMAL(14,8) NULL,
    pat_cr DECIMAL(20,2) NULL,
    ebitda_cr DECIMAL(20,2) NULL,
    net_debt_cr DECIMAL(20,2) NULL,
    net_worth_cr DECIMAL(20,2) NULL,
    eps_inr DECIMAL(18,6) NULL,
    bvps_inr DECIMAL(18,6) NULL,
    pe_ratio_x DECIMAL(18,6) NULL,
    pb_ratio_x DECIMAL(18,6) NULL,
    enterprise_value_cr DECIMAL(20,2) NULL,
    ev_ebitda_x DECIMAL(18,6) NULL,
    earnings_yield_pct DECIMAL(14,8) NULL,
    price_to_eps_x DECIMAL(18,6) NULL,
    price_to_bvps_x DECIMAL(18,6) NULL,
    valuation_basis VARCHAR(100) NULL,
    notes VARCHAR(1500) NULL
);

CREATE TABLE stg.earnings_events (
    event_id VARCHAR(30) NULL,
    quarter_label VARCHAR(20) NULL,
    period_end DATE NULL,
    announcement_date DATE NULL,
    presentation_date DATE NULL,
    audio_date DATE NULL,
    transcript_date DATE NULL,
    event_type VARCHAR(80) NULL,
    gross_revenue_cr DECIMAL(20,2) NULL,
    ebitda_reported_cr DECIMAL(20,2) NULL,
    ebitda_recurring_cr DECIMAL(20,2) NULL,
    pat_reported_associates_cr DECIMAL(20,2) NULL,
    pat_recurring_cr DECIMAL(20,2) NULL,
    revenue_yoy_pct DECIMAL(14,8) NULL,
    recurring_ebitda_yoy_pct DECIMAL(14,8) NULL,
    recurring_pat_yoy_pct DECIMAL(14,8) NULL,
    special_or_notable_event VARCHAR(1000) NULL,
    comparability_notes VARCHAR(1500) NULL,
    source_id VARCHAR(60) NULL,
    source_page VARCHAR(50) NULL,
    source_url VARCHAR(1000) NULL
);

CREATE TABLE stg.earnings_market_link (
    event_id VARCHAR(30) NULL,
    quarter_label VARCHAR(20) NULL,
    announcement_date DATE NULL,
    event_month_key VARCHAR(10) NULL,
    pre_event_month_key VARCHAR(10) NULL,
    post_event_month_key VARCHAR(10) NULL,
    ril_pre_event_return_pct DECIMAL(14,8) NULL,
    nifty_pre_event_return_pct DECIMAL(14,8) NULL,
    pre_event_excess_return_pct DECIMAL(14,8) NULL,
    ril_event_month_return_pct DECIMAL(14,8) NULL,
    nifty_event_month_return_pct DECIMAL(14,8) NULL,
    event_month_excess_return_pct DECIMAL(14,8) NULL,
    ril_post_event_return_pct DECIMAL(14,8) NULL,
    nifty_post_event_return_pct DECIMAL(14,8) NULL,
    post_event_excess_return_pct DECIMAL(14,8) NULL,
    event_month_ril_close_inr DECIMAL(20,6) NULL,
    event_month_nifty_close DECIMAL(20,6) NULL,
    market_data_cutoff DATE NULL,
    market_link_interpretation VARCHAR(1000) NULL,
    notes VARCHAR(1500) NULL
);
GO


/*
PHASE 4.2 LOAD MAP — every major source sheet lands in STG before DW:
    DS01 -> stg.annual_financials
    DS02 -> stg.financial_performance
    DS03/04/05/06/07 -> stg.business_operating_kpis
    DS08 -> stg.balance_sheet
    DS09 -> stg.profit_loss
    DS10 -> stg.cash_flow
    DS11 -> stg.annual_segment_financials
    Batch3_Quarterly_Core -> stg.quarterly_financials
    Quarterly_Segment_Financials -> stg.quarterly_segment_financials
    Quarterly_Business_KPIs -> stg.quarterly_business_kpis
    RIL_Market_Monthly -> stg.ril_market_monthly
    Benchmark_NIFTY50_Monthly -> stg.nifty50_monthly
    Valuation_Historical -> stg.valuation_historical
    Earnings_Events -> stg.earnings_events
    Earnings_Market_Link -> stg.earnings_market_link
*/

-- ============================================================================
-- 4. AUDIT / DATA-QUALITY TABLES
-- ============================================================================
CREATE TABLE audit.etl_batch (
    batch_id             BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    batch_name           VARCHAR(100) NOT NULL,
    started_at           DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    completed_at         DATETIME2(0) NULL,
    status               VARCHAR(20) NOT NULL DEFAULT 'STARTED',
    row_count            INT NULL,
    error_count          INT NULL,
    notes                VARCHAR(2000) NULL
);

CREATE TABLE audit.data_quality_result (
    dq_result_id         BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    batch_id             BIGINT NOT NULL,
    table_name            VARCHAR(150) NOT NULL,
    check_name            VARCHAR(150) NOT NULL,
    expected_value        VARCHAR(500) NULL,
    actual_value          VARCHAR(500) NULL,
    status                VARCHAR(20) NOT NULL,
    checked_at            DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    notes                 VARCHAR(2000) NULL,
    CONSTRAINT fk_dq_batch FOREIGN KEY (batch_id) REFERENCES audit.etl_batch(batch_id)
);
GO

-- ============================================================================
-- 5. RECOMMENDED ANALYTICAL VIEWS
-- ============================================================================

CREATE OR ALTER VIEW mart.vw_quarterly_performance AS
SELECT
    d.fiscal_year_quarter_key,
    d.fiscal_year_quarter_key AS quarter_key,
    d.fiscal_year,
    d.fiscal_quarter_name,
    f.gross_revenue_cr,
    f.ebitda_cr,
    f.pat_reported_cr,
    f.pat_adjusted_cr,
    f.ebitda_margin_pct,
    f.oneoff_adjustment_cr
FROM dw.fact_quarterly_financials f
JOIN dw.dim_date d
  ON f.date_key = d.date_key;
GO

CREATE OR ALTER VIEW mart.vw_segment_performance AS
SELECT
    d.fiscal_year_quarter_key,
    d.fiscal_year,
    d.fiscal_quarter_name,
    s.segment_name,
    f.gross_value_sales_services_cr,
    f.ebitda_cr,
    f.ebit_cr,
    f.segment_assets_cr,
    f.segment_liabilities_cr
FROM dw.fact_quarterly_segment_financials f
JOIN dw.dim_date d ON f.date_key=d.date_key
JOIN dw.dim_segment s ON f.segment_key=s.segment_key;
GO

CREATE OR ALTER VIEW mart.vw_business_kpis AS
SELECT
    d.fiscal_year_quarter_key,
    d.fiscal_year,
    d.fiscal_quarter_name,
    b.business_name,
    m.metric_name,
    f.kpi_value,
    f.unit_of_measure,
    f.metric_type,
    f.data_status
FROM dw.fact_business_kpi f
JOIN dw.dim_date d ON f.date_key=d.date_key
JOIN dw.dim_business b ON f.business_key=b.business_key
JOIN dw.dim_metric m ON f.metric_key=m.metric_key;
GO

CREATE OR ALTER VIEW mart.vw_market_performance AS
SELECT
    d.month_key,
    d.calendar_date,
    s.security_code,
    s.security_name,
    f.close_value,
    f.high_value,
    f.low_value,
    f.published_return_pct,
    f.calculated_return_pct
FROM dw.fact_market_monthly f
JOIN dw.dim_date d ON f.date_key=d.date_key
JOIN dw.dim_security s ON f.security_key=s.security_key;
GO

CREATE OR ALTER VIEW mart.vw_valuation_trends AS
SELECT
    d.fiscal_year,
    s.security_name,
    f.pe_ratio,
    f.pb_ratio,
    f.ev_ebitda,
    f.earnings_yield_pct,
    f.reported_market_cap_cr,
    f.enterprise_value_cr
FROM dw.fact_valuation_annual f
JOIN dw.dim_date d ON f.date_key=d.date_key
JOIN dw.dim_security s ON f.security_key=s.security_key;
GO

CREATE OR ALTER VIEW mart.vw_earnings_market_events AS
SELECT
    e.event_id,
    e.event_type,
    e.event_date,
    e.announcement_date,
    d.fiscal_year_quarter_key,
    fe.revenue_cr,
    fe.ebitda_reported_cr,
    fe.ebitda_recurring_cr,
    fe.pat_reported_associates_cr,
    fe.pat_recurring_cr,
    fe.revenue_yoy_pct,
    fe.recurring_ebitda_yoy_pct,
    fe.recurring_pat_yoy_pct,
    l.event_month_excess_return_pct,
    l.post_event_excess_return_pct
FROM dw.fact_earnings_event fe
JOIN dw.dim_event e ON fe.event_key=e.event_key
JOIN dw.dim_date d ON d.calendar_date=e.event_date
LEFT JOIN dw.fact_earnings_market_link l ON fe.event_key=l.event_key;
GO

-- ============================================================================
-- 6. DATA-QUALITY RULES TO IMPLEMENT DURING LOAD
-- ============================================================================

/*
DQ-01  Date completeness:
       Every fact date_key must resolve to dw.dim_date.

DQ-02  Quarterly uniqueness:
       One row per quarter in fact_quarterly_financials.

DQ-03  Segment uniqueness:
       One row per quarter + segment in fact_quarterly_segment_financials.

DQ-04  KPI uniqueness:
       One row per quarter + business + metric.

DQ-05  Market uniqueness:
       One row per month + security.

DQ-06  OHLC logical rule:
       low_value <= close_value <= high_value.

DQ-07  Financial positivity:
       Revenue, EBITDA and reported production values must not be negative.

DQ-08  Segment bridge:
       Sum of segment gross VSS + intersegment relationship must reconcile
       to consolidated VSS according to the source's reported bridge.

DQ-09  Bonus treatment:
       Pre-Oct-2024 price/EPS and price/BVPS analysis must apply the documented
       1:1 bonus basis. Do not silently mix price bases.

DQ-10  Earnings cut-off:
       Do not infer July/August 2026 market returns for the Q1 FY27 earnings
       event while the current market source ends 30-Jun-2026.

DQ-11  Source traceability:
       Every loaded fact row must have a valid source_key when the source is
       available.

DQ-12  Approximation flag:
       Any source-reported approximation must retain is_approximate/data_status
       rather than being converted to false precision.

DQ-13  Staging completeness:
       Every major source workbook sheet mapped into the warehouse must first land
       in a dedicated stg table before transformation into dw facts.

DQ-14  Daily date spine:
       dw.dim_date is a daily calendar. Fiscal-quarter keys intentionally repeat
       across all dates within that quarter and therefore must not be UNIQUE.
*/

-- ============================================================================
-- 7. POWER BI MODELING RULES
-- ============================================================================
/*
1. Prefer mart views for Power BI import where a stable analytical grain exists.
2. Use dw dimensions as conformed slicers:
      Date, Business, Segment, Metric, Security, Event.
3. Avoid many-to-many relationships where a bridge or conformed dimension exists.
4. Do not relate monthly market facts directly to quarterly KPI facts on text labels.
5. Use Dim_Date / fiscal keys as the time spine.
6. Keep market, valuation and earnings-event facts separate from operating KPI facts.
7. Measures (QoQ, YoY, contribution, margins) should be implemented in SQL views
   only when stable and reusable; presentation-specific measures remain DAX.
*/
