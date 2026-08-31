SELECT 
    a.appointment_id,
    a.patient_id,
    a.appointment_date,
    a.status,
    p.first_name + ' ' + p.last_name AS patient_name,
    p.gender,
    p.date_of_birth,
    doc.first_name + ' ' + doc.last_name AS doctor_name,
    dep.department_name
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors doc ON a.doctor_id = doc.doctor_id
JOIN Departments dep ON doc.department_id = dep.department_id