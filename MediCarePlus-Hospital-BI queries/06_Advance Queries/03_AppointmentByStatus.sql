
--Appointments by Status
SELECT
    status,
    COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY status
ORDER BY TotalAppointments DESC;