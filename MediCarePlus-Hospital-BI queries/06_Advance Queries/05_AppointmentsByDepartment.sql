-- Appointments by Department
SELECT
    dep.department_name,
    COUNT(a.appointment_id) AS TotalAppointments
FROM Appointments a
JOIN Doctors d
    ON a.doctor_id = d.doctor_id
JOIN Departments dep
    ON d.department_id = dep.department_id
GROUP BY dep.department_name
ORDER BY TotalAppointments DESC;