USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[FactMedicalRecords] (
    record_id, appointment_key, patient_key,
    doctor_key, department_key, date_key,
    diagnosis_code, diagnosis_description,
    follow_up_required, follow_up_date, record_date
)
SELECT
    mr.record_id,
    fa.appointment_key,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(mr.record_date, 'yyyyMMdd') AS INT),
    mr.diagnosis_code,
    mr.diagnosis_description,
    mr.follow_up_required,
    mr.follow_up_date,
    mr.record_date
FROM [MediCarePlus].[dbo].[MedicalRecords] mr
JOIN [MediCarePlus_DW].[dbo].[FactAppointments] fa   ON mr.appointment_id = fa.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimPatients]      dp   ON mr.patient_id     = dp.patient_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]       dd   ON mr.doctor_id      = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments]   ddep ON dd.department_id  = ddep.department_id;
GO

PRINT 'FactMedicalRecords loaded with ' +
      CAST((SELECT COUNT(*) FROM FactMedicalRecords) AS VARCHAR) + ' rows';
GO