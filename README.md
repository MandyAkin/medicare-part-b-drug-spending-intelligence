# Medicare Part B Drug Spending Intelligence

### An End-to-End SQL Server & Power BI Analytics Solution

## Executive Summary

This project demonstrates an end-to-end business intelligence solution designed to analyze pharmaceutical spending, utilization, claim costs, and spending concentration using publicly available Centers for Medicare & Medicaid Services (CMS) data.

The solution integrates SQL-based data transformation, relational database design, dimensional modeling, advanced DAX calculations, and interactive Power BI reporting to support healthcare financial analysis and data-driven decision-making.

## Dashboard Overview

![Interactive Medicare Part B Drug Spending Dashboard](Screenshot%202026-12-04%20015701.png)

The interactive dashboard enables stakeholders to:

- Evaluate total Medicare Part B drug spending and utilization.
- Identify high-spending pharmaceutical products and generic drugs.
- Analyze pharmaceutical spending concentration.
- Compare average spending per claim across drug products.
- Investigate spending patterns using logarithmic visualizations.
- Dynamically switch between brand-name and generic-name analysis.
- Filter results by reporting period, brand name, and generic name.


## Key Performance Indicators

| KPI | Baseline Result |
|---|---:|
| Total Reported Medicare Spending | $109.06 Billion |
| Total Claims | Approximately 88 Million |
| Distinct Drug Products | 909 |
| Average Spending per Claim | $1.24K |
| Reported Beneficiary Counts | Approximately 52 Million |
| Spending per Reported Beneficiary | $2.08K |
| Top 10 Brand Spending Concentration | 32.2% |

Results reflect the combined available reporting periods.

## Technology Stack

| Technology | Application |
|---|---|
| SQL Server | Database development and data storage |
| T-SQL | Data transformation, validation, and relational modeling |
| SQL Server Management Studio | Database administration and query development |
| Power BI Desktop | Semantic modeling and interactive reporting |
| Power Query | Data connectivity and refresh metadata |
| DAX | Dynamic measures and analytical calculations |
| GitHub | Project documentation and version control |

## Data Architecture

The solution follows a structured analytics pipeline:

```mermaid
flowchart TD
    A[CMS Public Dataset] --> B[SQL Server Raw Data]
    B --> C[Staging and Transformation]
    C --> D[Data Quality Validation]
    D --> E[Dimensional Data Model]
    E --> F[Power BI Semantic Model]
    F --> G[DAX Analytical Measures]
    G --> H[Interactive Dashboard]
```

## Dimensional Data Model

![Power BI Star Schema and Model Relationships](Screenshot%202026-12-04%20015728.png)

A star schema was developed to support efficient analytical querying, reusable dimensions, and consistent filtering.

```mermaid
erDiagram
    dim_DrugProduct ||--o{ fact_MedicareDrugSpending : DrugProductKey
    dim_ReportingPeriod ||--o{ fact_MedicareDrugSpending : ReportingPeriodKey
```

| Table | Purpose | Records |
|---|---|---:|
| fact_MedicareDrugSpending | Pharmaceutical spending and utilization metrics | 1,692 |
| dim_DrugProduct | Brand, generic, and HCPCS product attributes | 909 |
| dim_ReportingPeriod | Reporting period attributes and coverage | 2 |

### Database Development

- Raw data ingestion into SQL Server.
- Staging table development.
- Reporting period parsing and standardization.
- Financial data type conversion.
- Dimensional table development.
- Surrogate key implementation.
- Primary and foreign key constraints.
- Referential integrity validation.
- SQL reporting view development.

## Data Quality and Validation

SQL validation queries were developed to evaluate:

- Missing reporting years.
- Missing brand names.
- Missing HCPCS codes.
- Negative spending values.
- Zero-beneficiary records.
- Duplicate records at the intended reporting grain.
- Referential integrity between fact and dimension tables.

The initial validation identified no missing reporting years, missing brand names, missing HCPCS codes, negative spending values, or duplicate records at the tested grain.

## Advanced Power BI Functionality

### Analytical Calculations

- Dynamic spending and utilization measures.
- Weighted average spending calculations.
- Top-N pharmaceutical spending analysis.
- Spending concentration ratios.
- Cumulative spending percentage calculations.
- Distinct drug product counts.

### Interactive Reporting

- Bookmark-based brand and generic navigation.
- Dynamic slicers.
- Cross-visual filtering.
- Pareto analysis.
- Dual-axis combination charts.
- Logarithmic scatter plot analysis.
- Dataset refresh metadata.
- Customized report theme.

## Key Business Insights

- Reported Medicare Part B drug spending exceeds $109 billion across the available reporting periods.
- The ten highest-spending brand-name products represent approximately 32% of reported spending.
- Pharmaceutical expenditures are concentrated among a relatively small subset of drug products.
- Spending per claim varies substantially across pharmaceutical products.
- Logarithmic visualization enables meaningful exploration of products across several orders of magnitude.

## Data Source

Centers for Medicare & Medicaid Services (CMS)

**Medicare Quarterly Part B Spending by Drug**

https://data.cms.gov/

### Reporting Coverage

- 2025: Q1–Q4
- 2026: Q1–Q2

### Analytical Limitations

- Reporting periods contain unequal numbers of quarters and should not be interpreted as directly comparable annual totals.
- Individual quarterly observations are not available in the imported dataset.
- Summed beneficiary counts represent reported drug-level beneficiary counts rather than unique patients.
- Average spending per claim does not necessarily represent the acquisition cost or price of an individual dose.
- The dataset does not include proprietary purchasing agreements, rebates, acquisition costs, or profit margins.

## Accessing the Power BI Report

The Power BI report was developed using imported data from a local SQL Server database.

The PBIX file can be opened in Power BI Desktop to explore the imported data, semantic model, DAX measures, and interactive report functionality.

Refreshing the underlying SQL data requires a compatible SQL Server database and updated connection settings.

## Potential Future Enhancements

- Pharmaceutical acquisition cost and reimbursement modeling.
- Biosimilar adoption and substitution analysis.
- Purchasing and pricing scenario simulations.
- Forecasting and expenditure trend analysis.
- Automated data ingestion and scheduled refresh pipelines.

---

*Independent professional portfolio project developed using publicly available healthcare data. No proprietary employer or patient-level data is included.*
