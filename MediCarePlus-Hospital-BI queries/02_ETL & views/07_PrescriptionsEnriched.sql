SELECT 
    pr.prescription_id,
    pr.record_id,
    pr.medication_name,
    pr.dosage,
    pr.start_date,
    pr.end_date,
    mr.diagnosis_description,
    mr.follow_up_required,
    p.first_name + ' ' + p.last_name AS patient_name,
    doc.first_name + ' ' + doc.last_name AS doctor_name,
    dep.department_name
FROM Prescriptions pr
JOIN MedicalRecords mr ON pr.record_id = mr.record_id
JOIN Patients p ON mr.patient_id = p.patient_id
JOIN Doctors doc ON mr.doctor_id = doc.doctor_id
JOIN Departments dep ON doc.department_id = dep.department_id