# Health Care Operations Analytics

[![Project type](https://img.shields.io/badge/project-healthcare%20analytics-2563EB?style=for-the-badge)](https://github.com/MuminOyewole/health-care-operations-analytics)
[![Workflow](https://img.shields.io/badge/workflow-MySQL%20%E2%86%92%20ODBC%20%E2%86%92%20Excel-0F766E?style=for-the-badge)](https://github.com/MuminOyewole/health-care-operations-analytics)
[![Methods](https://img.shields.io/badge/methods-SQL%20%7C%20Power%20Query%20%7C%20Power%20Pivot-EA580C?style=for-the-badge)](https://github.com/MuminOyewole/health-care-operations-analytics)
[![Source](https://img.shields.io/badge/source-Medium%20article-7C3AED?style=for-the-badge)](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9)

A portfolio repository documenting a healthcare operations analytics project that moves patient visit records from MySQL into Excel. The project uses SQL for data-quality checks and business questions, ODBC for database connectivity, Power Query for further cleaning, Power Pivot and DAX for measures, and PivotTables and an Excel dashboard for reporting.

**Original article:** [Read the full Medium write-up](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9)

## Table of contents

- [Project overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Original project screenshots](#original-project-screenshots)
- [SQL checks for duplicates and NULLs](#sql-checks-for-duplicates-and-nulls)
- [Data cleaning](#data-cleaning)
- [Analysis](#analysis)
- [PivotTables](#pivottables)
- [Dashboard](#dashboard)
- [Key insights](#key-insights)
- [Recommendations](#recommendations)
- [Tools used](#tools-used)
- [Repository structure](#repository-structure)
- [Conclusion](#conclusion)
- [Source](#source)

## Project overview

The project is centred on a healthcare operations dataset containing 500 patient visit records. The data was stored in a MySQL database named `Healthcare Operations` and held in a table named `patient_visits`.

The documented workflow covers database creation, SQL cleaning, SQL exploration, an ODBC connection to Excel, Power Query cleaning, DAX measures in Power Pivot, PivotTables, and an interactive dashboard.

## Objectives

The documented objectives were to:

- Connect MySQL healthcare data to Excel.
- Check and clean the `patient_visits` table.
- Answer business questions with SQL.
- Standardise imported data in Power Query.
- Create reusable calculations with Power Pivot and DAX.
- Explore patient visits, diagnoses, insurance providers, dates and medication with PivotTables.
- Present the analysis through an Excel dashboard.

## Dataset

The dataset contains 500 patient visit records. The article names these fields:

- Patient ID
- Visit ID
- Visit date
- Diagnosis
- Medication
- Insurance provider
- Visit reason

The records cover January 1, 2022, to December 29, 2023. The source article does not publish a downloadable raw data file or the original Excel workbook. The included [`Healthcare_Operations_Analytics.xlsx`](./Healthcare_Operations_Analytics.xlsx) is a portfolio workbook that records the documented process and results without inventing source records.

## Original project screenshots

The following images are the original figures embedded in the source article. No replacement or generated illustrations are included.

### Figures 1–2 — SQL data-quality checks

![Figure 1 — Checking for duplicates](Images/figure-01-duplicate-check.png)

![Figure 2 — NULL values updated](Images/figure-02-null-values-updated.png)

### Figures 3–8 — SQL analysis questions

![Figure 3 — Distinct number of patients](Images/figure-03-distinct-patients.png)

![Figure 4 — Earliest and latest visit date](Images/figure-04-date-range.png)

![Figure 5 — Frequently occurring diagnosis](Images/figure-05-diagnosis-frequency.png)

![Figure 6 — Most-used insurance providers](Images/figure-06-insurance-providers.png)

![Figure 7 — Visit distribution by year and month](Images/figure-07-monthly-yearly-visits.png)

![Figure 8 — Annual comparison between 2022 and 2023](Images/figure-08-annual-comparison.png)

### Figures 9–10 — Power Query cleaning

![Figure 9 — Further cleaning and standardisation in Power Query](Images/figure-09-power-query-cleaning.png)

![Figure 10 — Overview of the further-cleaned data](Images/figure-10-cleaned-data-overview.png)

### Figure 11 — PivotTables

![Figure 11 — PivotTables](Images/figure-11-pivottables.png)

### Figure 12 — Dashboard

![Figure 12 — Dashboard](Images/figure-12-dashboard.png)

All images above are sourced from the [original Medium article](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9).

## SQL checks for duplicates and NULLs

The first data-quality check examined `patient_visits` for duplicate records. The article reports that no duplicate records were identified.

The second check examined columns for missing or `NULL` values. Missing information was found in `visit_reason`. The documented cleaning action replaced those values with `Unknown` using SQL `UPDATE` and `SET` statements.

Reusable query patterns are included in [`sql/data_quality_checks.sql`](./sql/data_quality_checks.sql). The article documents the table and outcomes but does not publish the exact original query text, so the duplicate-column list is kept as an explicit placeholder.

## Data cleaning

The documented cleaning process took place in both MySQL and Excel:

1. Create the `Healthcare Operations` database.
2. Import the dataset into the `patient_visits` table.
3. Check for duplicate records.
4. Check for missing values.
5. Replace missing `visit_reason` values with `Unknown`.
6. Connect MySQL to Excel with ODBC.
7. Import `patient_visits` into Excel.
8. Format the ID column as text in Power Query.
9. Use **Close & Load** to load the prepared data into Excel.

Formatting the ID as text preserves it as an identifier rather than treating it as a number for mathematical calculations.

## Analysis

After cleaning, the project used SQL to answer six business questions:

1. How many patients are in the dataset?
2. What are the earliest and latest visit dates?
3. Which diagnosis appears most frequently?
4. Which insurance provider is used most frequently?
5. How are patient visits distributed by year and month?
6. How do the 2022 and 2023 patterns compare?

The SQL exploration reported 500 patient visits and 500 distinct patient IDs. The article also documented diagnosis, insurance, monthly, annual and medication frequencies in its findings section.

## PivotTables

Power Pivot and DAX were used to create reusable measures. The article describes measures as calculations that summarise data in the context in which they are analysed. Examples named in the article include total visits and distinct patients.

PivotTables were then used to explore:

- Total patient visits.
- Number of distinct patients.
- Diagnosis distribution.
- Insurance-provider frequency.
- Monthly visit distribution.
- Yearly visit comparison.
- Medication frequency.

## Dashboard

The original article includes a dashboard screenshot showing the final reporting view. It is preserved as Figure 12 in the `Images/` folder and included in the screenshot gallery above.

## Key insights

The following findings are reported in the source article for this dataset:

- **Overall operations:** 500 patient visits and 500 distinct patient IDs.
- **Date coverage:** January 1, 2022, to December 29, 2023.
- **Diagnosis:** Flu was most frequent with 176 cases. Allergy was lowest with 49 cases.
- **Insurance:** Aetna had the highest representation with 151 records. Medicare had the lowest with 46 records.
- **Monthly visits:** May had the highest activity with 48 visits. January had the lowest with 31 visits.
- **Annual visits:** 2022 recorded 255 visits, or 51%. 2023 recorded 245 visits, or 49%.
- **Medication:** Ibuprofen was most frequent with 145 records. Antihistamine was lowest with 55 records.

The article states that these figures describe this dataset and should not be interpreted as evidence of disease prevalence in the wider population. Medication frequency alone does not establish prescribing appropriateness, treatment effectiveness, or a relationship between a medication and a diagnosis.

## Recommendations

The source article recommends that healthcare administrators:

1. Investigate the high frequency of Flu diagnoses.
2. Improve planning around monthly visit patterns.
3. Monitor insurance-provider distribution.
4. Continue monitoring yearly performance.
5. Improve data quality and documentation.
6. Expand future analysis into diagnosis–medication relationships, monthly diagnosis trends, insurance patterns across years, and repeat patient visits where the data permits.

## Tools used

- **MySQL:** Database creation, data storage and SQL checks.
- **SQL:** Duplicate checks, missing-value handling and business-question analysis.
- **ODBC Connector:** Connection between MySQL and Excel.
- **Microsoft Excel:** Data preparation, analysis and reporting.
- **Power Query:** Further cleaning and ID standardisation.
- **Power Pivot:** Data modelling and measures.
- **DAX:** Reusable calculations in Power Pivot.
- **PivotTables:** Summaries across visits, patients, diagnoses, providers, dates and medication.

## Repository structure

```text
.
├── Healthcare_Operations_Analytics.xlsx
├── Images
│   ├── figure-01-duplicate-check.png
│   ├── figure-02-null-values-updated.png
│   ├── figure-03-distinct-patients.png
│   ├── figure-04-date-range.png
│   ├── figure-05-diagnosis-frequency.png
│   ├── figure-06-insurance-providers.png
│   ├── figure-07-monthly-yearly-visits.png
│   ├── figure-08-annual-comparison.png
│   ├── figure-09-power-query-cleaning.png
│   ├── figure-10-cleaned-data-overview.png
│   ├── figure-11-pivottables.png
│   └── figure-12-dashboard.png
├── sql
│   ├── README.md
│   └── data_quality_checks.sql
└── README.md
```

## Conclusion

The healthcare operations project demonstrates how SQL and Excel can work together in one analytical workflow. The process moved from MySQL database creation and data-quality checks to ODBC connectivity, Power Query cleaning, Power Pivot and DAX measures, PivotTables, and dashboard reporting.

The article’s main lesson is that analytics depends on asking clear business questions, preparing data carefully, interpreting patterns, and communicating results through a format that supports better decisions.

## Source

All project information and all screenshots in `Images/` come from the original article:

- [From MySQL to Excel: Exploring Healthcare Data Through SQL, Power Query and Power Pivot — Medium](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9)

Author: [Mutalibmumin](https://medium.com/@mutalibmumin870)
