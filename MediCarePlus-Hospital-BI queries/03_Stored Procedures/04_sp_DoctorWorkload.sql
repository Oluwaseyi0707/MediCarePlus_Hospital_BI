CREATE PROCEDURE sp_DoctorWorkload
AS
BEGIN
    SELECT
        d.doctor_id,
        d.first_name + ' ' + d.last_name AS DoctorName,
        dep.department_name,
        COUNT(a.appointment_id) AS TotalAppointments
    FROM Doctors d
    LEFT JOIN Appointments a
        ON d.doctor_id = a.doctor_id
    INNER JOIN Departments dep
        ON d.department_id = dep.department_id
    GROUP BY
        d.doctor_id,
        d.first_name,
        d.last_name,
        dep.department_name
    ORDER BY TotalAppointments DESC;
END;
GO





EXEC sp_DoctorWorkload;