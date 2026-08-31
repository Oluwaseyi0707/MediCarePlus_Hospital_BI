-- Follow-Up Rate by Department
WITH FollowUpSummary AS (
    SELECT
        dep.department_name,
        COUNT(mr.record_id) AS TotalRecords,
        SUM(CASE WHEN mr.follow_up_required = 1 THEN 1 ELSE 0 END) AS FollowUpCases
    FROM MedicalRecords mr
    JOIN Doctors d ON mr.doctor_id = d.doctor_id
    JOIN Departments dep ON d.department_id = dep.department_id
    GROUP BY dep.department_name
)
SELECT
    department_name,
    TotalRecords,
    FollowUpCases,
    TotalRecords - FollowUpCases AS NonFollowUpCases,
    ROUND(100.0 * FollowUpCases / NULLIF(TotalRecords, 0), 2) AS FollowUpRatePercent,
    RANK() OVER (
        ORDER BY 100.0 * FollowUpCases / NULLIF(TotalRecords, 0) DESC
    ) AS FollowUpRank
FROM FollowUpSummary
ORDER BY FollowUpRatePercent DESC;