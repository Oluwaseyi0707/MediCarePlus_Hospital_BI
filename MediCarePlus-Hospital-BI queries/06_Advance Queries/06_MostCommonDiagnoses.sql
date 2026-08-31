--Top 10 Most Common Diagnoses
SELECT TOP 10
    diagnosis_description,
    COUNT(*) AS DiagnosisCount
FROM MedicalRecords
GROUP BY diagnosis_description
ORDER BY DiagnosisCount DESC;