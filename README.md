# Health Care Operations Analytics

![Portfolio project](https://img.shields.io/badge/Portfolio-Healthcare%20Analytics-167C80?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-Database%20%26%20SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Microsoft Excel](https://img.shields.io/badge/Microsoft%20Excel-Reporting-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Power Query](https://img.shields.io/badge/Power%20Query-Data%20Cleaning-742774?style=for-the-badge)
![Power Pivot](https://img.shields.io/badge/Power%20Pivot-%26%20DAX-5B2C83?style=for-the-badge)

A portfolio project that follows patient visit records from MySQL through SQL validation, ODBC connectivity, Power Query cleaning, Power Pivot measures, PivotTables, and an Excel dashboard.

The README places each original project screenshot beside the stage it documents. The images are sourced from the companion [Medium article](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9), so the visual evidence appears with the related process instead of as a separate screenshot gallery.

## Contents

- [Project overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Data quality checks](#data-quality-checks)
- [SQL analysis](#sql-analysis)
- [Excel data preparation](#excel-data-preparation)
- [PivotTables and measures](#pivottables-and-measures)
- [Dashboard](#dashboard)
- [Key insights](#key-insights)
- [Recommendations](#recommendations)
- [Tools used](#tools-used)
- [Repository structure](#repository-structure)
- [Conclusion](#conclusion)
- [Source](#source)

![01 — Project overview](https://img.shields.io/badge/01-Project%20overview-167C80?style=flat-square)
## Project overview

The project analyses a healthcare operations dataset containing patient visit records. The documented workflow begins with a MySQL database named `Healthcare Operations` and a `patient_visits` table. It ends with an Excel reporting model containing Power Query-prepared data, Power Pivot and DAX measures, PivotTables, and an interactive dashboard.

The analysis focuses on operational questions about visit volume, patient IDs, diagnosis, insurance providers, dates, and medication frequency. The reported figures describe this dataset. They are not estimates of disease prevalence in the wider population.

**Project documentation:** [From MySQL to Excel: Exploring Healthcare Data Through SQL, Power Query and Power Pivot](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9)

### Project files

| File | Description |
| --- | --- |
| [`Healthcare_Operations_Analytics.xlsx`](Healthcare_Operations_Analytics.xlsx) | Portfolio workbook containing the documented process, summaries, and reporting structure. |
| [`sql/data_quality_checks.sql`](sql/data_quality_checks.sql) | Reusable SQL patterns for duplicate and `NULL` checks. |
| [`sql/README.md`](sql/README.md) | Notes on the SQL patterns and source limitations. |
| [`Images/`](Images/) | Original screenshots placed beside their related workflow stages below. |

![02 — Objectives](https://img.shields.io/badge/02-Objectives-167C80?style=flat-square)
## Objectives

- Connect MySQL healthcare data to Excel.
- Check and clean the `patient_visits` table.
- Answer operational questions with SQL.
- Standardise imported data in Power Query.
- Create reusable calculations with Power Pivot and DAX.
- Explore visits, diagnoses, insurance providers, dates, and medication with PivotTables.
- Present the analysis through an Excel dashboard.

![03 — Dataset](https://img.shields.io/badge/03-Dataset-167C80?style=flat-square)
## Dataset

The dataset contains **500 patient visit records**. The article names these fields:

| Field | Role in the analysis |
| --- | --- |
| Patient ID | Identifier for the patient record. |
| Visit ID | Identifier for the visit. |
| Visit date | Date and time of the patient visit. |
| Diagnosis | Diagnosis recorded for the visit. |
| Medication | Medication recorded for the visit. |
| Insurance provider | Provider associated with the visit. |
| Visit reason | Reason recorded for the visit. |

The records cover **January 1, 2022, to December 29, 2023**. The source article does not publish a downloadable raw data file or the original Excel workbook. The included workbook documents the process and reported results without creating source records.

![04 — Data quality checks](https://img.shields.io/badge/04-Data%20quality%20checks-167C80?style=flat-square)
## Data quality checks

The first stage checks the `patient_visits` table before analysis. The workflow looks for duplicate IDs and missing values that could affect visit counts and category summaries.

### Duplicate-record check

The SQL query groups records by `id` and returns only groups with more than one occurrence. The result grid is empty, and the article reports that no duplicate records were identified.

![MySQL duplicate-record check for patient visits](Images/figure-01-duplicate-check.png)

*Figure 1 — The duplicate check returns no repeated IDs in the visible result grid.*

### Replacing missing visit reasons

The second check identifies missing values in `visit_reason`. The documented cleaning action replaces `NULL` values with `Unknown` using an `UPDATE` and `SET` statement.

![MySQL update replacing NULL visit reasons with Unknown](Images/figure-02-null-values-updated.png)

*Figure 2 — Missing visit reasons are standardised before the data is used in Excel.*

Reusable query patterns are included in [`sql/data_quality_checks.sql`](sql/data_quality_checks.sql). The patterns use an explicit placeholder for the duplicate-column list because the source article does not publish the complete original query text.

![05 — SQL analysis](https://img.shields.io/badge/05-SQL%20analysis-167C80?style=flat-square)
## SQL analysis

After the quality checks, the SQL exploration answers six operational questions about the patient visit data.

### How many patients are in the dataset?

The query counts records in `patient_visits`. The visible result is **500 total patients**.

![SQL result showing 500 total patients](Images/figure-03-distinct-patients.png)

*Figure 3 — The patient-count query returns 500 records.*

### What are the earliest and latest visit dates?

The query uses `MIN(visit_date)` and `MAX(visit_date)` to establish the time coverage. The visible result runs from **2022-01-01** to **2023-12-29**.

![SQL result showing the earliest and latest visit dates](Images/figure-04-date-range.png)

*Figure 4 — The date-range query establishes the reporting period.*

### Which diagnosis appears most frequently?

The diagnosis query groups records by diagnosis, counts each category, and sorts the result in descending order. Flu is most frequent with **176 cases**, followed by Hypertension with **114**, Diabetes with **101**, Infection with **60**, and Allergy with **49**.

![SQL result showing diagnosis frequencies](Images/figure-05-diagnosis-frequency.png)

*Figure 5 — Diagnosis counts are ranked from the most frequent category to the least frequent.*

### Which insurance provider is used most frequently?

The insurance query groups visits by `insurance_provider` and sorts by the number of records. Aetna has the highest representation with **151 records**. Medicare has the lowest with **46**.

![SQL result showing insurance-provider frequencies](Images/figure-06-insurance-providers.png)

*Figure 6 — The provider-frequency query compares the five insurance categories.*

### How are visits distributed by year and month?

The monthly query extracts the year and month from `visit_date`, groups the records, and orders the results chronologically. This creates the monthly and yearly view used for visit-pattern analysis.

![SQL query for monthly and yearly visit distribution](Images/figure-07-monthly-yearly-visits.png)

*Figure 7 — Year and month fields are used to build the time-based visit summary.*

### How do 2022 and 2023 compare?

The annual comparison filters the data to 2022 and 2023 and groups visits by year and month. The article reports **255 visits in 2022**, or **51%**, and **245 visits in 2023**, or **49%**.

![SQL query comparing 2022 and 2023 visits](Images/figure-08-annual-comparison.png)

*Figure 8 — The comparison query supports the year-over-year visit summary.*

![06 — Excel data preparation](https://img.shields.io/badge/06-Excel%20data%20preparation-167C80?style=flat-square)
## Excel data preparation

The cleaned MySQL table is connected to Excel through ODBC. Power Query is then used to inspect the imported fields, check column quality, and standardise the data before loading it into the workbook.

### Power Query quality profile

The Power Query view shows the imported patient visit fields with valid, error, and empty-value indicators. The `id` column is formatted as text so it remains an identifier rather than a number used for mathematical calculations.

![Power Query profile of cleaned patient visit data](Images/figure-09-power-query-cleaning.png)

*Figure 9 — Power Query confirms the prepared columns and applies the documented type-cleaning step.*

### Cleaned data loaded into Excel

After the Power Query steps are applied, the prepared table is loaded into Excel. The visible table includes patient IDs, visit dates, diagnoses, medications, and insurance providers.

![Cleaned patient visit data loaded into Excel](Images/figure-10-cleaned-data-overview.png)

*Figure 10 — The cleaned patient visit table is ready for measures and PivotTables.*

![07 — PivotTables and measures](https://img.shields.io/badge/07-PivotTables%20%26%20measures-167C80?style=flat-square)
## PivotTables and measures

Power Pivot and DAX are used to create reusable measures. The documented examples include total visits and distinct patients. PivotTables then organise the prepared data into operational summaries.

The analysis sheet includes views for:

- Total patient visits.
- Distinct patient count.
- Diagnosis distribution.
- Insurance-provider frequency.
- Monthly visit distribution.
- Annual visit comparison.
- Medication frequency.

![PivotTables showing healthcare operations KPIs and category summaries](Images/figure-11-pivottables.png)

*Figure 11 — PivotTables combine headline KPIs with monthly, diagnosis, and medication summaries.*

![08 — Dashboard](https://img.shields.io/badge/08-Dashboard-167C80?style=flat-square)
## Dashboard

The final dashboard brings the operational summaries into one reporting view. It contains KPI cards for total visits, total patients, most common diagnosis, and top insurance provider. It also includes a monthly visit trend, a 2022-versus-2023 comparison, diagnosis distribution, insurance-provider frequency, and medication frequency.

The visible dashboard reports:

- **Total visits:** 500.
- **Total patients:** 500.
- **Most common diagnosis:** Flu, with 176 records.
- **Top insurance provider:** Aetna, with 151 records.
- **Most frequent medication:** Ibuprofen, with 145 records.

Filters for diagnosis and visit date month allow the reporting view to be explored by category and time period.

![Healthcare operations analytics Excel dashboard](Images/figure-12-dashboard.png)

*Figure 12 — The dashboard presents the cleaned data and PivotTable outputs as an operational reporting view.*

![09 — Key insights](https://img.shields.io/badge/09-Key%20insights-167C80?style=flat-square)
## Key insights

- **Overall operations:** The dataset contains 500 patient visits and 500 distinct patient IDs.
- **Date coverage:** Visits run from January 1, 2022, to December 29, 2023.
- **Diagnosis frequency:** Flu is most frequent with 176 cases. Allergy is lowest with 49 cases.
- **Insurance distribution:** Aetna has the highest representation with 151 records. Medicare has the lowest with 46 records.
- **Monthly activity:** May has the highest activity with 48 visits. January has the lowest with 31 visits.
- **Annual activity:** 2022 records 255 visits, or 51%. 2023 records 245 visits, or 49%.
- **Medication frequency:** Ibuprofen is most frequent with 145 records. Antihistamine is lowest with 55 records.

These figures describe this dataset. Medication frequency alone does not establish prescribing appropriateness, treatment effectiveness, or a relationship between a medication and a diagnosis.

![10 — Recommendations](https://img.shields.io/badge/10-Recommendations-167C80?style=flat-square)
## Recommendations

1. **Investigate the high frequency of Flu diagnoses.** Review whether the pattern reflects seasonal demand, service mix, or another operational factor.
2. **Plan around monthly visit patterns.** Use the monthly summaries to support staffing and capacity planning.
3. **Monitor insurance-provider distribution.** Track provider volume when reviewing administrative workload and service demand.
4. **Continue monitoring yearly performance.** Compare 2022 and 2023 as new records become available.
5. **Improve data quality and documentation.** Keep missing-value treatment and identifier formatting traceable.
6. **Extend the analysis.** Explore diagnosis–medication relationships, monthly diagnosis trends, insurance patterns across years, and repeat patient visits where the data permits.

![11 — Tools used](https://img.shields.io/badge/11-Tools%20used-167C80?style=flat-square)
## Tools used

- **MySQL:** Database creation, storage, and SQL quality checks.
- **SQL:** Duplicate checks, missing-value handling, and business-question analysis.
- **ODBC Connector:** Connection between MySQL and Excel.
- **Microsoft Excel:** Data preparation, analysis, and reporting.
- **Power Query:** Further cleaning and ID standardisation.
- **Power Pivot:** Data modelling and measures.
- **DAX:** Reusable calculations in Power Pivot.
- **PivotTables:** Summaries across visits, patients, diagnoses, providers, dates, and medication.

![12 — Repository structure](https://img.shields.io/badge/12-Repository%20structure-167C80?style=flat-square)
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

![13 — Conclusion](https://img.shields.io/badge/13-Conclusion-167C80?style=flat-square)
## Conclusion

The healthcare operations project demonstrates how SQL and Excel can work together in one analytical workflow. The process moves from MySQL data-quality checks to ODBC connectivity, Power Query cleaning, Power Pivot and DAX measures, PivotTables, and dashboard reporting.

The project’s main lesson is that useful operational reporting depends on clear questions, traceable preparation, appropriate summaries, and a final presentation that makes the results easy to interpret.

![14 — Source](https://img.shields.io/badge/14-Source-167C80?style=flat-square)
## Source

All project information and screenshots are from the original article:

- [From MySQL to Excel: Exploring Healthcare Data Through SQL, Power Query and Power Pivot — Medium](https://medium.com/@mutalibmumin870/from-mysql-to-excel-exploring-healthcare-data-through-sql-power-query-and-power-pivot-2220922f50f9)

Author: [Mutalibmumin](https://medium.com/@mutalibmumin870)
