# Master Data Quality Assessment

**Intermediate portfolio project | SQL Server + Excel**

## Overview
Assessment of 90 fictional master-data records across Customer, INVC, and Potential Customer. Demonstrates SQL profiling, rule-based validation, issue identification, scoring and dashboard reporting.

## Deliverables
- `SQL_Complete_Profiling_Queries.sql` – completeness, conformity, validity, duplicate, consistency-style and scorecard queries.
- `Excel_Data_Quality_Dashboard.xlsx` – Dashboard, Raw Data, Scorecard Data, Issue Log, Rulebook and Read Me.
- `fictional_master_data.csv` – synthetic source data.

## Scoring
Dimension score = records passing all rules in a dimension / total records × 100. Overall score = unweighted average of four dimensions.

## Limitation
The TX99 exception is synthetic and is not a real tax rule or genuine cross-system consistency check. Production consistency should compare corresponding source/target attributes using rules agreed with data owners.

All records are fictional.
