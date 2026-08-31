-- 16: Department Revenue and Appointment Share
SELECT
    dep.department_name,
    dep.location,
    dep.head_of_dept,
    COUNT(DISTINCT d.doctor_id) AS TotalDoctors,
    COUNT(a.appointment_id) AS TotalAppointments,
    SUM(b.total_amount) AS TotalRevenue,
    SUM(b.consultation_fee) AS TotalConsultationFee,
    SUM(b.medication_cost) AS TotalMedicationCost,
    SUM(b.laboratory_cost) AS TotalLaboratoryCost,
    SUM(b.procedure_cost) AS TotalProcedureCost,
    ROUND(
        100.0 * COUNT(a.appointment_id) /
        (SELECT COUNT(*) FROM Appointments), 2
    ) AS AppointmentSharePercent,
    ROUND(
        100.0 * SUM(b.total_amount) /
        (SELECT SUM(total_amount) FROM Billing), 2
    ) AS RevenueSharePercent
FROM Departments dep
JOIN Doctors d ON dep.department_id = d.department_id
JOIN Appointments a ON d.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
GROUP BY
    dep.department_name,
    dep.location,
    dep.head_of_dept
ORDER BY TotalRevenue DESC;