USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[FactPrescriptions] (
    prescription_id, record_key, patient_key,
    doctor_key, department_key, date_key,
    medication_name, dosage, frequency,
    duration_days, start_date, end_date,
    refills, is_active
)
SELECT
    pr.prescription_id,
    fmr.record_key,
    fmr.patient_key,
    fmr.doctor_key,
    fmr.department_key,
    CAST(FORMAT(pr.start_date, 'yyyyMMdd') AS INT),
    pr.medication_name,
    pr.dosage,
    pr.frequency,
    pr.duration_days,
    pr.start_date,
    pr.end_date,
    pr.refills,
    pr.is_active
FROM [MediCarePlus].[dbo].[Prescriptions] pr
JOIN [MediCarePlus_DW].[dbo].[FactMedicalRecords] fmr
    ON pr.record_id = fmr.record_id;
GO

PRINT 'FactPrescriptions loaded with ' +
      CAST((SELECT COUNT(*) FROM FactPrescriptions) AS VARCHAR) + ' rows';
GO