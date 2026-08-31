-- Doctor Performance with Ranking within Department
SELECT
    d.first_name + ' ' + d.last_name AS DoctorName,
    d.specialization,
    d.years_experience,
    dep.department_name,
    COUNT(a.appointment_id) AS TotalAppointments,
    RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS OverallRank,
    RANK() OVER (
        PARTITION BY dep.department_name
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS RankWithinDepartment,
    NTILE(4) OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS PerformanceQuartile
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
JOIN Departments dep ON d.department_id = dep.department_id
WHERE d.is_active = 1
GROUP BY
    d.first_name,
    d.last_name,
    d.specialization,
    d.years_experience,
    dep.department_name
ORDER BY OverallRank;