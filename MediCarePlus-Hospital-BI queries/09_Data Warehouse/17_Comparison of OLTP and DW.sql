-- Quick OLTP vs DW comparison
SELECT 'Departments' AS TableName,
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Departments) AS OLTP,
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.DimDepartments) AS DW
UNION ALL
SELECT 'Doctors',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Doctors),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.DimDoctors)
UNION ALL
SELECT 'Patients',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Patients),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.DimPatients)
UNION ALL
SELECT 'Appointments',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Appointments),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.FactAppointments)
UNION ALL
SELECT 'Billing',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Billing),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.FactBilling)
UNION ALL
SELECT 'MedicalRecords',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.MedicalRecords),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.FactMedicalRecords)
UNION ALL
SELECT 'Prescriptions',
    (SELECT COUNT(*) FROM MediCarePlus.dbo.Prescriptions),
    (SELECT COUNT(*) FROM MediCarePlus_DW.dbo.FactPrescriptions);