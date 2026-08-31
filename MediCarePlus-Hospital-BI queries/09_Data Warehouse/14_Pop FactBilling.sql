USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[FactBilling] (
    billing_id, appointment_key, patient_key,
    doctor_key, department_key, date_key,
    consultation_fee, medication_cost,
    laboratory_cost, procedure_cost,
    total_amount, amount_paid,
    payment_method, payment_status,
    insurance_provider, insurance_claim_no,
    billing_date
)
SELECT
    b.billing_id,
    fa.appointment_key,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(b.billing_date, 'yyyyMMdd') AS INT),
    b.consultation_fee,
    b.medication_cost,
    b.laboratory_cost,
    b.procedure_cost,
    b.total_amount,
    b.amount_paid,
    b.payment_method,
    b.payment_status,
    b.insurance_provider,
    b.insurance_claim_no,
    b.billing_date
FROM [MediCarePlus].[dbo].[Billing] b
JOIN [MediCarePlus_DW].[dbo].[FactAppointments] fa   ON b.appointment_id = fa.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimPatients]      dp   ON b.patient_id     = dp.patient_id
JOIN [MediCarePlus].[dbo].[Appointments]        a    ON b.appointment_id = a.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]       dd   ON a.doctor_id      = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments]   ddep ON dd.department_id = ddep.department_id;
GO

PRINT 'FactBilling loaded with ' +
      CAST((SELECT COUNT(*) FROM FactBilling) AS VARCHAR) + ' rows';
GO