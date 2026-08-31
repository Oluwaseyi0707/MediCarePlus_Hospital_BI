--Total Patients by Gender
SELECT
    gender,
    COUNT(*) AS TotalPatients
FROM Patients
GROUP BY gender;