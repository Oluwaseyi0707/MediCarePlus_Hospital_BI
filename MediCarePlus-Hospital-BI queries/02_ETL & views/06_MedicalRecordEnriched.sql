SELECT 
    mr.record_id,
    mr.patient_id,
    mr.doctor_id,
    mr.appointment_id,
    mr.diagnosis_description,
    mr.follow_up_required,
    mr.record_date,
    p.first_name + ' ' + p.last_name AS patient_name,
    p.gender,
    p.date_of_birth,
    doc.first_name + ' ' + doc.last_name AS doctor_name,
    dep.department_name
FROM MedicalRecords mr
JOIN Patients p ON mr.patient_id = p.patient_id
JOIN Doctors doc ON mr.doctor_id = doc.doctor_id
JOIN Departments dep ON doc.department_id = dep.department_id