-- =============================================
-- MediCare Plus — Advanced Indexes
-- =============================================

-- Covering index for appointment analytics
-- Avoids table lookups when filtering by doctor and date
CREATE NONCLUSTERED INDEX [IX_Appointments_Doctor_Date_Patient]
ON [dbo].[Appointments] ([doctor_id], [appointment_date])
INCLUDE ([patient_id], [status]);
GO

-- Covering index for billing revenue queries
-- Speeds up department revenue analysis through join chain
CREATE NONCLUSTERED INDEX [IX_Billing_Appointment_Status]
ON [dbo].[Billing] ([appointment_id], [payment_status])
INCLUDE ([total_amount], [amount_paid], [billing_date]);
GO

-- Covering index for medical records follow-up analysis
CREATE NONCLUSTERED INDEX [IX_MedicalRecords_FollowUp_Doctor]
ON [dbo].[MedicalRecords] ([follow_up_required], [doctor_id])
INCLUDE ([patient_id], [diagnosis_description], [record_date]);
GO

-- Covering index for prescription duration analysis
CREATE NONCLUSTERED INDEX [IX_Prescriptions_Active_Start]
ON [dbo].[Prescriptions] ([is_active], [start_date])
INCLUDE ([medication_name], [duration_days], [record_id]);
GO

-- Filtered index — active doctors only
-- Smaller index, faster lookups for active doctor queries
CREATE NONCLUSTERED INDEX [IX_Doctors_Active_Department]
ON [dbo].[Doctors] ([department_id], [is_active])
WHERE [is_active] = 1;
GO

-- Filtered index — active patients only
CREATE NONCLUSTERED INDEX [IX_Patients_Active_City]
ON [dbo].[Patients] ([city], [is_active])
WHERE [is_active] = 1;
GO

-- Filtered index — unpaid billing only
-- Dramatically speeds up outstanding balance queries
CREATE NONCLUSTERED INDEX [IX_Billing_Unpaid]
ON [dbo].[Billing] ([payment_status], [billing_date])
INCLUDE ([patient_id], [appointment_id], [total_amount], [amount_paid])
WHERE [payment_status] IN ('Pending', 'Overdue');
GO