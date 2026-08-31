-- Top 10 Patients by Hospital Visits
SELECT TOP 10
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    COUNT(a.appointment_id) AS TotalVisits
FROM Patients p
JOIN Appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.first_name,
    p.last_name
ORDER BY TotalVisits DESC;