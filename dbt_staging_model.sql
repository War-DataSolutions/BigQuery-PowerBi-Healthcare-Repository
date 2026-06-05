CREATE OR REPLACE TABLE `mamata-data-project.raw_healthcare_data.stg_hospital_analytics` AS
SELECT 
    patient_id,
    UPPER(patient_name) AS clean_patient_name,
    admission_date,
    discharge_date,
    DATE_DIFF(discharge_date, admission_date, DAY) AS total_stay_days,
    COALESCE(insurance_provider, 'Uninsured') AS insurance_company,
    COALESCE(billing_amount, 0.00) AS clean_billing_amount,
    claim_status
FROM 
    `mamata-data-project.raw_healthcare_data.raw_hospital_transactions`;
