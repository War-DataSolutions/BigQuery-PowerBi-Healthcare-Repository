# Healthcare Operations & Patient Analytics

![Healthcare Dashboard](Hospital_Data.png)

## Project Overview
Since production-level clinical and hospital data is highly confidential, I designed and simulated a real-world messy dataset with 3,200 patient records inside Google BigQuery. This project demonstrates an end-to-end analytics pipeline—handling clinical data quality anomalies, engineering patient length of stay metrics, and deploying an executive operational dashboard.

## Tech Stack Used
* **Cloud Data Warehouse:** Google BigQuery
* **Data Transformation:** SQL (DBT-style staging architecture)
* **Business Intelligence:** Microsoft Power BI Desktop

---

## Data Pipeline Architecture

### 1. Raw Injection Layer (`01_raw_table_generation.sql`)
Generated simulated patient transactions with built-in data anomalies, including missing billing records and null insurance fields to simulate real-world data collection gaps.

### 2. DBT Staging Transformation Layer (`02_dbt_staging_model.sql`)
Engineered a clean staging model inside BigQuery to optimize data structures for reporting:
* Standardized patient strings via `UPPER(patient_name)`.
* Calculated operational performance metrics using `DATE_DIFF(discharge, admission, DAY)` to track patient Length of Stay (LOS).
* Enforced structural data integrity by mapping unlogged insurance fields to `'Uninsured'` and missing finances to `0.00` via `COALESCE()`.

### 3. Executive Visualization Layer
Extracted the structured staging table into Power BI to develop core operational metrics:
* **Total Revenue & Patient Count:** Operational scale metrics.
* **Average Length of Stay:** Critical healthcare metric for bed management.
* **Insurance Claim Matrix:** Applied conditional data bars to highlight approved and volatile claim volumes immediately.

---

## How to Review
1. Open `01_raw_table_generation.sql` to check raw transaction generator logic.
2. Open `02_dbt_staging_model.sql` to inspect operational logic and schemas.
