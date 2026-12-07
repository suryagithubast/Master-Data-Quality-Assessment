
# Master Data Quality Assessment

An end-to-end data quality assessment project using SQL Server and Excel to evaluate master data quality across Customer, INVC and Potential Customer records.

## 1. Project Overview

This project demonstrates how data quality rules can be applied to fictional master data to identify missing, invalid, inconsistent and duplicate information.

**Dataset:** 90 fictional records  
**Data Objects:** Customer, INVC, Potential Customer  
**Tools:** SQL Server, Excel

## 2. Business Objective

The objective is to assess master data quality, identify data issues and provide measurable quality indicators to support data governance and remediation activities.

## 3. Data Quality Dimensions

| Dimension | Score |
|---|---:|
| Completeness | 76.67% |
| Conformity | 76.67% |
| Validity | 83.33% |
| Consistency | 90.00% |
| Overall Quality | 81.67% |

Overall quality is calculated as the unweighted average of the four dimension scores.

## 4. Dashboard Preview

![Master Data Quality Dashboard](images/data-quality-dashboard-preview.png)

## 5. Key Findings

- 90 fictional records assessed across three data objects.
- 66 rule-level issue instances identified.
- Completeness and conformity were the main improvement areas.
- Duplicate email checks were reported separately from the overall quality score.

## 6. SQL Assessment

SQL profiling queries are included to assess:

- Missing values
- Invalid email formats
- Invalid dates
- Invalid country and status values
- Invalid phone formats
- Duplicate email addresses
- Synthetic tax-reference validation

## 7. Excel Scorecard

The Excel workbook includes:

- Dashboard
- Raw Data
- Scorecard Data
- Issue Log
- Rulebook
- Read Me

## 8. Project Files

| File | Description |
|---|---|
| fictional_master_data.csv | Fictional sample dataset |
| SQL_Complete_Profiling_Queries.sql | SQL profiling query pack |
| Excel_Data_Quality_Dashboard.xlsx | Excel quality scorecard |
| README.md | Project documentation |

## 9. Tools & Technologies

- SQL Server
- Microsoft Excel
- Data Profiling
- Data Quality Assessment
- Data Governance
- Duplicate Detection

## 10. Important Note

This project uses fictional sample data for portfolio demonstration. The consistency dimension uses a synthetic tax-reference validation rule; it does not represent an actual cross-system comparison.

---

**Created by:** Surya The Analyst
