-- Top Diagnosis per Department using ROW_NUMBER
WITH DiagnosisRanked AS (
    SELECT
        dep.department_name,
        mr.diagnosis_description,
        mr.diagnosis_code,
        COUNT(*) AS DiagnosisCount,
        ROW_NUMBER() OVER (
            PARTITION BY dep.department_name
            ORDER BY COUNT(*) DESC
        ) AS RowNum
    FROM MedicalRecords mr
    JOIN Doctors d ON mr.doctor_id = d.doctor_id
    JOIN Departments dep ON d.department_id = dep.department_id
    GROUP BY
        dep.department_name,
        mr.diagnosis_description,
        mr.diagnosis_code
)
SELECT
    department_name,
    diagnosis_code,
    diagnosis_description AS TopDiagnosis,
    DiagnosisCount
FROM DiagnosisRanked
WHERE RowNum = 1
ORDER BY DiagnosisCount DESC;