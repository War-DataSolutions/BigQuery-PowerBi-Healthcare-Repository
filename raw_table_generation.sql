CREATE OR REPLACE TABLE `mamata-data-project.raw_healthcare_data.raw_hospital_transactions` AS
SELECT 
    CONCAT('P', CAST(1000 + MOD(num, 1500) AS STRING)) AS patient_id, 
    CONCAT('Patient_Name_', CAST(MOD(num, 1500) AS STRING)) AS patient_name,
    DATE_ADD(DATE '2026-01-01', INTERVAL CAST(FLOOR(num / 10) AS INT64) DAY) AS admission_date,
    DATE_ADD(DATE '2026-01-05', INTERVAL CAST(FLOOR(num / 10) + MOD(num, 5) AS INT64) DAY) AS discharge_date,
    CASE 
        WHEN MOD(num, 4) = 0 THEN 'Cigna'
        WHEN MOD(num, 4) = 1 THEN 'Aetna'
        WHEN MOD(num, 4) = 2 THEN 'Blue Cross'
        ELSE NULL 
    END AS insurance_provider,
    CASE 
        WHEN MOD(num, 7) = 0 THEN NULL 
        ELSE ROUND(1500 + (MOD(num, 100) * 85.5), 2)
    END AS billing_amount,
    CASE 
        WHEN MOD(num, 3) = 0 THEN 'Approved'
        WHEN MOD(num, 3) = 1 THEN 'Pending'
        ELSE 'Rejected'
    END AS claim_status
FROM 
    UNNEST(GENERATE_ARRAY(1, 3200)) AS num;
