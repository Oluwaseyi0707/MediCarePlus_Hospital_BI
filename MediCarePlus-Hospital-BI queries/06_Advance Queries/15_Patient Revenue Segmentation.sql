-- Patient Revenue Segmentation using CASE WHEN
SELECT
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    p.gender,
    DATEDIFF(YEAR, p.date_of_birth, GETDATE()) AS Age,
    p.blood_group,
    p.city,
    COUNT(a.appointment_id) AS TotalVisits,
    SUM(b.total_amount) AS TotalBilled,
    SUM(b.amount_paid) AS TotalPaid,
    SUM(b.total_amount - b.amount_paid) AS OutstandingBalance,
    CASE
        WHEN SUM(b.total_amount) >= 100000 THEN 'High Value'
        WHEN SUM(b.total_amount) >= 50000  THEN 'Medium Value'
        ELSE 'Low Value'
    END AS PatientSegment,
    CASE
        WHEN COUNT(a.appointment_id) >= 5 THEN 'Frequent'
        WHEN COUNT(a.appointment_id) >= 3 THEN 'Regular'
        ELSE 'Occasional'
    END AS VisitFrequency
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE p.is_active = 1
GROUP BY
    p.patient_id,
    p.first_name,
    p.last_name,
    p.gender,
    p.date_of_birth,
    p.blood_group,
    p.city
ORDER BY TotalBilled DESC;