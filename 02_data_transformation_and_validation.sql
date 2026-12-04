/*
Project: Medicare Part B Drug Spending Intelligence
Source: CMS Medicare Quarterly Part B Spending by Drug
Purpose: Data transformation and quality validation
Platform: Microsoft SQL Server

This script documents the core transformation logic
and validation queries used during development.
*/

USE PharmDataSetCMS;
GO

/* 1. DATA TRANSFORMATION */

SELECT
    Brnd_Name,
    Gnrc_Name,
    HCPCS_Cd,
    HCPCS_Desc,
    TRY_CONVERT(INT, LEFT([Year], 4)) AS ReportingYear,
    [Year] AS OriginalReportingPeriod,
    CASE
        WHEN [Year] LIKE '%Q1-Q4%' THEN 4
        WHEN [Year] LIKE '%Q1-Q2%' THEN 2
        ELSE NULL
    END AS QuartersIncluded,
    Tot_Benes,
    Tot_Clms,
    CAST(Tot_Spndng AS DECIMAL(18,2)) AS TotalSpending,
    CAST(Avg_Spnd_Per_Bene AS DECIMAL(18,2))
        AS AvgSpendingPerBeneficiary,
    CAST(Avg_Spnd_Per_Clm AS DECIMAL(18,2))
        AS AvgSpendingPerClaim
FROM [Medicare Quarterly Part B Spending by Drug];


/* 2. DATA QUALITY VALIDATION */

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN ReportingYear IS NULL
        THEN 1 ELSE 0 END) AS MissingYears,
    SUM(CASE WHEN Brnd_Name IS NULL
        THEN 1 ELSE 0 END) AS MissingBrandNames,
    SUM(CASE WHEN HCPCS_Cd IS NULL
        THEN 1 ELSE 0 END) AS MissingDrugCodes,
    SUM(CASE WHEN TotalSpending < 0
        THEN 1 ELSE 0 END) AS NegativeSpending,
    SUM(CASE WHEN Tot_Benes = 0
        THEN 1 ELSE 0 END) AS ZeroBeneficiaryRecords
FROM stg_MedicareDrugSpending_v2;


/* 3. DUPLICATE DETECTION */

SELECT
    ReportingYear,
    HCPCS_Cd,
    Brnd_Name,
    COUNT(*) AS RecordCount
FROM stg_MedicareDrugSpending_v2
GROUP BY
    ReportingYear,
    HCPCS_Cd,
    Brnd_Name
HAVING COUNT(*) > 1;


/* 4. REPORTING PERIOD RECONCILIATION */

SELECT
    ReportingYear,
    OriginalReportingPeriod,
    QuartersIncluded,
    COUNT(*) AS RecordCount,
    SUM(TotalSpending) AS TotalSpending
FROM stg_MedicareDrugSpending_v2
GROUP BY
    ReportingYear,
    OriginalReportingPeriod,
    QuartersIncluded
ORDER BY ReportingYear;


/* 5. REFERENTIAL INTEGRITY VALIDATION */

SELECT
    COUNT(*) AS FactRecords,
    SUM(CASE WHEN d.DrugProductKey IS NULL
        THEN 1 ELSE 0 END) AS UnmatchedDrugProducts,
    SUM(CASE WHEN r.ReportingPeriodKey IS NULL
        THEN 1 ELSE 0 END) AS UnmatchedReportingPeriods
FROM fact_MedicareDrugSpending AS f
LEFT JOIN dim_DrugProduct AS d
    ON f.DrugProductKey = d.DrugProductKey
LEFT JOIN dim_ReportingPeriod AS r
    ON f.ReportingPeriodKey = r.ReportingPeriodKey;


/* 6. FINANCIAL RECONCILIATION */

SELECT
    SUM(TotalSpending) AS TotalMedicareSpending,
    SUM(CAST(Tot_Clms AS BIGINT)) AS TotalClaims,
    SUM(CAST(Tot_Benes AS BIGINT)) AS ReportedBeneficiaries,
    SUM(TotalSpending) /
        NULLIF(SUM(CAST(Tot_Clms AS BIGINT)), 0)
        AS AverageSpendingPerClaim,
    COUNT(DISTINCT DrugProductKey) AS DistinctDrugProducts
FROM fact_MedicareDrugSpending;


/* 7. TOP 10 GENERIC DRUG SPENDING */

SELECT TOP (10)
    d.Gnrc_Name,
    SUM(f.TotalSpending) AS TotalMedicareSpending
FROM fact_MedicareDrugSpending AS f
INNER JOIN dim_DrugProduct AS d
    ON f.DrugProductKey = d.DrugProductKey
GROUP BY d.Gnrc_Name
ORDER BY TotalMedicareSpending DESC;
