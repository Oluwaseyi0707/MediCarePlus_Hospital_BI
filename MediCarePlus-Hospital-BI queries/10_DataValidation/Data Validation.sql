-- Doing validation checks

USE MediCarePlus;
GO

-- =============================================
-- Critical columns that should never be null
-- =============================================

-- Patients null check
SELECT
    'Patients' AS TableName,
    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS Null_first_name,
    SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS Null_last_name,
    SUM(CASE WHEN date_of_birth IS NULL THEN 1 ELSE 0 END) AS Null_date_of_birth,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS Null_gender,
    SUM(CASE WHEN blood_group IS NULL THEN 1 ELSE 0 END) AS Null_blood_group,
    SUM(CASE WHEN national_id IS NULL THEN 1 ELSE 0 END) AS Null_national_id
FROM Patients;

-- Doctors null check
SELECT
    'Doctors' AS TableName,
    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS Null_first_name,
    SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS Null_last_name,
    SUM(CASE WHEN specialization IS NULL THEN 1 ELSE 0 END) AS Null_specialization,
    SUM(CASE WHEN department_id IS NULL THEN 1 ELSE 0 END) AS Null_department_id,
    SUM(CASE WHEN license_number IS NULL THEN 1 ELSE 0 END) AS Null_license_number,
    SUM(CASE WHEN hire_date IS NULL THEN 1 ELSE 0 END) AS Null_hire_date
FROM Doctors;

-- Appointments null check
SELECT
    'Appointments' AS TableName,
    SUM(CASE WHEN patient_id IS NULL THEN 1 ELSE 0 END) AS Null_patient_id,
    SUM(CASE WHEN doctor_id IS NULL THEN 1 ELSE 0 END) AS Null_doctor_id,
    SUM(CASE WHEN appointment_date IS NULL THEN 1 ELSE 0 END) AS Null_appointment_date,
    SUM(CASE WHEN status IS NULL THEN 1 ELSE 0 END) AS Null_status,
    SUM(CASE WHEN reason_for_visit IS NULL THEN 1 ELSE 0 END) AS Null_reason_for_visit
FROM Appointments;

-- Billing null check
SELECT
    'Billing' AS TableName,
    SUM(CASE WHEN patient_id IS NULL THEN 1 ELSE 0 END) AS Null_patient_id,
    SUM(CASE WHEN appointment_id IS NULL THEN 1 ELSE 0 END) AS Null_appointment_id,
    SUM(CASE WHEN total_amount IS NULL THEN 1 ELSE 0 END) AS Null_total_amount,
    SUM(CASE WHEN amount_paid IS NULL THEN 1 ELSE 0 END) AS Null_amount_paid,
    SUM(CASE WHEN payment_status IS NULL THEN 1 ELSE 0 END) AS Null_payment_status,
    SUM(CASE WHEN billing_date IS NULL THEN 1 ELSE 0 END) AS Null_billing_date
FROM Billing;

-- MedicalRecords null check
SELECT
    'MedicalRecords' AS TableName,
    SUM(CASE WHEN patient_id IS NULL THEN 1 ELSE 0 END) AS Null_patient_id,
    SUM(CASE WHEN doctor_id IS NULL THEN 1 ELSE 0 END) AS Null_doctor_id,
    SUM(CASE WHEN diagnosis_code IS NULL THEN 1 ELSE 0 END) AS Null_diagnosis_code,
    SUM(CASE WHEN diagnosis_description IS NULL THEN 1 ELSE 0 END) AS Null_diagnosis_description,
    SUM(CASE WHEN record_date IS NULL THEN 1 ELSE 0 END) AS Null_record_date
FROM MedicalRecords;

-- Prescriptions null check
SELECT
    'Prescriptions' AS TableName,
    SUM(CASE WHEN record_id IS NULL THEN 1 ELSE 0 END) AS Null_record_id,
    SUM(CASE WHEN medication_name IS NULL THEN 1 ELSE 0 END) AS Null_medication_name,
    SUM(CASE WHEN dosage IS NULL THEN 1 ELSE 0 END) AS Null_dosage,
    SUM(CASE WHEN start_date IS NULL THEN 1 ELSE 0 END) AS Null_start_date,
    SUM(CASE WHEN duration_days IS NULL THEN 1 ELSE 0 END) AS Null_duration_days
FROM Prescriptions;

-- =============================================
-- DUPLICATE CHECKS
-- No duplicate records should exist
-- =============================================

-- Duplicate patients by national_id
SELECT
    'Duplicate Patients by National ID' AS CheckName,
    national_id,
    COUNT(*) AS DuplicateCount
FROM Patients
GROUP BY national_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

-- Duplicate doctors by license number
SELECT
    'Duplicate Doctors by License Number' AS CheckName,
    license_number,
    COUNT(*) AS DuplicateCount
FROM Doctors
GROUP BY license_number
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

-- Duplicate doctors by email
SELECT
    'Duplicate Doctors by Email' AS CheckName,
    email,
    COUNT(*) AS DuplicateCount
FROM Doctors
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

-- Duplicate billing records
-- Same patient, appointment and billing date
SELECT
    'Duplicate Billing Records' AS CheckName,
    patient_id,
    appointment_id,
    billing_date,
    COUNT(*) AS DuplicateCount
FROM Billing
GROUP BY patient_id, appointment_id, billing_date
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

-- Duplicate medical records
-- Same patient, doctor and record date
SELECT
    'Duplicate Medical Records' AS CheckName,
    patient_id,
    doctor_id,
    record_date,
    COUNT(*) AS DuplicateCount
FROM MedicalRecords
GROUP BY patient_id, doctor_id, record_date
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

-- =============================================
-- FK relationships must be valid
-- =============================================

-- Appointments with no matching patient
SELECT
    'Appointments — Invalid patient_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Appointments a
LEFT JOIN Patients p ON a.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

-- Appointments with no matching doctor
SELECT
    'Appointments — Invalid doctor_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Appointments a
LEFT JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE d.doctor_id IS NULL;

-- Billing with no matching appointment
SELECT
    'Billing — Invalid appointment_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Billing b
LEFT JOIN Appointments a ON b.appointment_id = a.appointment_id
WHERE a.appointment_id IS NULL;

-- Billing with no matching patient
SELECT
    'Billing — Invalid patient_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Billing b
LEFT JOIN Patients p ON b.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

-- MedicalRecords with no matching patient
SELECT
    'MedicalRecords — Invalid patient_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM MedicalRecords mr
LEFT JOIN Patients p ON mr.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

-- MedicalRecords with no matching doctor
SELECT
    'MedicalRecords — Invalid doctor_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM MedicalRecords mr
LEFT JOIN Doctors d ON mr.doctor_id = d.doctor_id
WHERE d.doctor_id IS NULL;

-- Prescriptions with no matching medical record
SELECT
    'Prescriptions — Invalid record_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Prescriptions pr
LEFT JOIN MedicalRecords mr ON pr.record_id = mr.record_id
WHERE mr.record_id IS NULL;

-- Doctors with no matching department
SELECT
    'Doctors — Invalid department_id' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Doctors d
LEFT JOIN Departments dep ON d.department_id = dep.department_id
WHERE dep.department_id IS NULL;

-- =============================================
-- BUSINESS RULE VALIDATION
-- Domain-specific checks
-- =============================================

-- Patients with future date of birth
SELECT
    'Patients — Future date of birth' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Patients
WHERE date_of_birth > CAST(GETDATE() AS DATE);

-- Patients with unrealistic age (over 120)
SELECT
    'Patients — Age over 120' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Patients
WHERE DATEDIFF(YEAR, date_of_birth, GETDATE()) > 120;

-- Billing where amount paid exceeds total amount
SELECT
    'Billing — Overpayment detected' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Billing
WHERE amount_paid > total_amount;

-- Billing with negative amounts
SELECT
    'Billing — Negative amounts' AS CheckName,
    SUM(CASE WHEN consultation_fee < 0 THEN 1 ELSE 0 END) AS Negative_consultation_fee,
    SUM(CASE WHEN medication_cost < 0 THEN 1 ELSE 0 END) AS Negative_medication_cost,
    SUM(CASE WHEN laboratory_cost < 0 THEN 1 ELSE 0 END) AS Negative_laboratory_cost,
    SUM(CASE WHEN procedure_cost < 0 THEN 1 ELSE 0 END) AS Negative_procedure_cost,
    SUM(CASE WHEN amount_paid < 0 THEN 1 ELSE 0 END) AS Negative_amount_paid
FROM Billing;

-- Prescriptions with invalid duration
SELECT
    'Prescriptions — Invalid duration' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Prescriptions
WHERE duration_days <= 0 OR duration_days > 365;

-- Appointments with future dates beyond 1 year
SELECT
    'Appointments — Far future dates' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Appointments
WHERE appointment_date > DATEADD(YEAR, 1, GETDATE());

-- Paid billing with zero amount paid
SELECT
    'Billing — Paid status but zero amount paid' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Billing
WHERE payment_status = 'Paid'
AND amount_paid = 0;

-- Overdue billing with future billing date
SELECT
    'Billing — Overdue with future date' AS CheckName,
    COUNT(*) AS InvalidCount
FROM Billing
WHERE payment_status = 'Overdue'
AND billing_date > CAST(GETDATE() AS DATE);

-- =============================================
-- Overall data quality score
-- =============================================

SELECT
    'Total Patients' AS Metric,
    COUNT(*) AS Value
FROM Patients
UNION ALL
SELECT 'Active Patients', COUNT(*) FROM Patients WHERE is_active = 1
UNION ALL
SELECT 'Inactive Patients', COUNT(*) FROM Patients WHERE is_active = 0
UNION ALL
SELECT 'Total Doctors', COUNT(*) FROM Doctors
UNION ALL
SELECT 'Active Doctors', COUNT(*) FROM Doctors WHERE is_active = 1
UNION ALL
SELECT 'Total Appointments', COUNT(*) FROM Appointments
UNION ALL
SELECT 'Completed Appointments', COUNT(*) FROM Appointments WHERE status = 'Completed'
UNION ALL
SELECT 'Cancelled Appointments', COUNT(*) FROM Appointments WHERE status = 'Cancelled'
UNION ALL
SELECT 'No-Show Appointments', COUNT(*) FROM Appointments WHERE status = 'No-Show'
UNION ALL
SELECT 'Total Billing Records', COUNT(*) FROM Billing
UNION ALL
SELECT 'Paid Bills', COUNT(*) FROM Billing WHERE payment_status = 'Paid'
UNION ALL
SELECT 'Pending Bills', COUNT(*) FROM Billing WHERE payment_status = 'Pending'
UNION ALL
SELECT 'Overdue Bills', COUNT(*) FROM Billing WHERE payment_status = 'Overdue'
UNION ALL
SELECT 'Waived Bills', COUNT(*) FROM Billing WHERE payment_status = 'Waived'
UNION ALL
SELECT 'Total Medical Records', COUNT(*) FROM MedicalRecords
UNION ALL
SELECT 'Follow-Up Required', COUNT(*) FROM MedicalRecords WHERE follow_up_required = 1
UNION ALL
SELECT 'Total Prescriptions', COUNT(*) FROM Prescriptions
UNION ALL
SELECT 'Active Prescriptions', COUNT(*) FROM Prescriptions WHERE is_active = 1;