# SQL checks

The healthcare article documents checks for duplicate records and missing values in `patient_visits`. It reports that no duplicates were identified and that missing values were found in `visit_reason`, which were replaced with `Unknown` using `UPDATE` and `SET`.

[`data_quality_checks.sql`](./data_quality_checks.sql) preserves that process. The duplicate-column list remains a placeholder because the article does not publish the exact original query text.
