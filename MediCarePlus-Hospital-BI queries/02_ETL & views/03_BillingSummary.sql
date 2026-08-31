CREATE VIEW vw_BillingSummary
AS
SELECT
    b.billing_id,
    b.billing_date,
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    b.consultation_fee,
    b.medication_cost,
    b.laboratory_cost,
    b.procedure_cost,
    b.total_amount,
    b.amount_paid,
    (b.total_amount - b.amount_paid) AS OutstandingBalance,
    b.payment_method,
    b.payment_status,
    b.insurance_provider
FROM Billing b
INNER JOIN Patients p
    ON b.patient_id = p.patient_id;
GO