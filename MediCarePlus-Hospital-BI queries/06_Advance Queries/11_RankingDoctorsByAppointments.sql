-- Ranking Doctors by Appointments
SELECT
    d.doctor_id,
    d.first_name + ' ' + d.last_name AS DoctorName,
    COUNT(a.appointment_id) AS TotalAppointments,
    RANK() OVER(
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS DoctorRank
FROM Doctors d
JOIN Appointments a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name;