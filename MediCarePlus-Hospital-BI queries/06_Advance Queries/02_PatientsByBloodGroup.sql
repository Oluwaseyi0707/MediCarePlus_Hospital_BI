
--Patients by BloodGroup
SELECT
    blood_group,
    COUNT(*) AS TotalPatients
FROM Patients
GROUP BY blood_group
ORDER BY TotalPatients DESC;