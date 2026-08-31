
--Top 10 Doctors by Number of Appointments
SELECT TOP 10
    d.doctor_id,
    d.first_name + ' ' + d.last_name AS DoctorName,
    COUNT(a.appointment_id) AS TotalAppointments
FROM Doctors d
JOIN Appointments a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY TotalAppointments DESC;