/*
RIL 360 — Phase 4.1 Schema Patch
Reason:
DS11 contains a formal annual segment table plus a secondary geographic table.
The original Phase 4.1 architecture included the segment table but did not
provide a dedicated geography staging/warehouse structure.

Run this once in RIL360 before the DS11 load.
*/

USE RIL360;
GO

IF SCHEMA_ID('stg') IS NULL
    EXEC('CREATE SCHEMA stg');
GO

IF SCHEMA_ID('dw') IS NULL
    EXEC('CREATE SCHEMA dw');
GO

IF SCHEMA_ID('mart') IS NULL
    EXEC('CREATE SCHEMA mart');
GO

/* --------------------------------------------------------------------------
   STAGING — DS11 secondary geographic information
   Grain: Financial_Year + Geography
   -------------------------------------------------------------------------- */
IF OBJECT_ID('stg.annual_geography', 'U') IS NULL
BEGIN
    CREATE TABLE stg.annual_geography (
        financial_year            VARCHAR(20)   NOT NULL,
        geography                 VARCHAR(100)  NOT NULL,
        external_turnover_cr      DECIMAL(20,2) NULL,
        non_current_assets_cr     DECIMAL(20,2) NULL,
        source_id                 VARCHAR(60)   NULL,
        source_page               VARCHAR(50)   NULL,
        source_url                VARCHAR(1000) NULL,
        notes                     VARCHAR(1500) NULL,
        CONSTRAINT pk_stg_annual_geography
            PRIMARY KEY (financial_year, geography)
    );
END;
GO

/* --------------------------------------------------------------------------
   DIMENSION — geography
   -------------------------------------------------------------------------- */
IF OBJECT_ID('dw.dim_geography', 'U') IS NULL
BEGIN
    CREATE TABLE dw.dim_geography (
        geography_key             INT IDENTITY(1,1) NOT NULL,
        geography_name            VARCHAR(100) NOT NULL,
        geography_type            VARCHAR(50)  NOT NULL DEFAULT 'Secondary Segment',
        CONSTRAINT pk_dim_geography
            PRIMARY KEY (geography_key),
        CONSTRAINT uq_dim_geography_name
            UNIQUE (geography_name)
    );
END;
GO

/* --------------------------------------------------------------------------
   FACT — annual geography
   Grain: one row per fiscal year + geography
   -------------------------------------------------------------------------- */
IF OBJECT_ID('dw.fact_annual_geography', 'U') IS NULL
BEGIN
    CREATE TABLE dw.fact_annual_geography (
        date_key                  INT           NOT NULL,
        geography_key             INT           NOT NULL,
        external_turnover_cr      DECIMAL(20,2) NULL,
        non_current_assets_cr     DECIMAL(20,2) NULL,
        source_key                INT           NULL,
        CONSTRAINT pk_fag
            PRIMARY KEY (date_key, geography_key),
        CONSTRAINT fk_fag_date
            FOREIGN KEY (date_key) REFERENCES dw.dim_date(date_key),
        CONSTRAINT fk_fag_geography
            FOREIGN KEY (geography_key) REFERENCES dw.dim_geography(geography_key),
        CONSTRAINT fk_fag_source
            FOREIGN KEY (source_key) REFERENCES dw.dim_source(source_key)
    );
END;
GO

/* --------------------------------------------------------------------------
   MART VIEW — annual geography
   -------------------------------------------------------------------------- */
CREATE OR ALTER VIEW mart.vw_annual_geography AS
SELECT
    d.fiscal_year,
    g.geography_name,
    f.external_turnover_cr,
    f.non_current_assets_cr
FROM dw.fact_annual_geography f
INNER JOIN dw.dim_date d
    ON f.date_key = d.date_key
INNER JOIN dw.dim_geography g
    ON f.geography_key = g.geography_key;
GO

SELECT
    OBJECT_SCHEMA_NAME(object_id) AS Schema_Name,
    OBJECT_NAME(object_id) AS Object_Name,
    type_desc AS Object_Type
FROM sys.objects
WHERE object_id IN (
    OBJECT_ID('stg.annual_geography'),
    OBJECT_ID('dw.dim_geography'),
    OBJECT_ID('dw.fact_annual_geography'),
    OBJECT_ID('mart.vw_annual_geography')
)
ORDER BY Schema_Name, Object_Name;
GO
