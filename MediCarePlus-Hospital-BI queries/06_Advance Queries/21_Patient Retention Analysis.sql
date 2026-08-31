-- Patient Retention Analysis using LEAD
WITH PatientVisits AS (
    SELECT
        patient_id,
        appointment_date,
        LEAD(appointment_date) OVER (
            PARTITION BY patient_id
            ORDER BY appointment_date
        ) AS NextVisitDate
    FROM Appointments
)
SELECT
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    p.gender,
    DATEDIFF(YEAR, p.date_of_birth, GETDATE()) AS Age,
    COUNT(pv.appointment_date) AS TotalVisits,
    MIN(pv.appointment_date) AS FirstVisit,
    MAX(pv.appointment_date) AS LastVisit,
    DATEDIFF(DAY, MIN(pv.appointment_date), MAX(pv.appointment_date)) AS DaysSinceFirstVisit,
    AVG(DATEDIFF(DAY, pv.appointment_date, pv.NextVisitDate)) AS AvgDaysBetweenVisits
FROM PatientVisits pv
JOIN Patients p ON pv.patient_id = p.patient_id
GROUP BY
    p.patient_id,
    p.first_name,
    p.last_name,
    p.gender,
    p.date_of_birth
HAVING COUNT(pv.appointment_date) > 1
ORDER BY TotalVisits DESC;