USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[FactAppointments] (
    appointment_id, patient_key, doctor_key,
    department_key, date_key, appointment_date,
    reason_for_visit, status, appointment_type
)
SELECT
    a.appointment_id,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(CAST(a.appointment_date AS DATE), 'yyyyMMdd') AS INT),
    a.appointment_date,
    a.reason_for_visit,
    a.status,
    a.appointment_type
FROM [MediCarePlus].[dbo].[Appointments] a
JOIN [MediCarePlus_DW].[dbo].[DimPatients]    dp   ON a.patient_id    = dp.patient_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]     dd   ON a.doctor_id     = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments] ddep ON dd.department_id = ddep.department_id;
GO

PRINT 'FactAppointments loaded with ' +
      CAST((SELECT COUNT(*) FROM FactAppointments) AS VARCHAR) + ' rows';
GO