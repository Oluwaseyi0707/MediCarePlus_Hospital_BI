-- Most Prescribed Medications
SELECT TOP 10
    medication_name,
    COUNT(*) AS PrescriptionCount
FROM Prescriptions
GROUP BY medication_name
ORDER BY PrescriptionCount DESC;