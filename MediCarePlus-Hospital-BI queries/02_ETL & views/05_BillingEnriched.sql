SELECT 
    b.billing_id,
    b.patient_id,
    b.appointment_id,
    b.total_amount,
    b.amount_paid,
    b.payment_status,
    b.payment_method,
    b.billing_date,
    a.appointment_date,
    doc.doctor_id,
    doc.first_name + ' ' + doc.last_name AS doctor_name,
    dep.department_id,
    dep.department_name
FROM Billing b
JOIN Appointments a ON b.appointment_id = a.appointment_id
JOIN Doctors doc ON a.doctor_id = doc.doctor_id
JOIN Departments dep ON doc.department_id = dep.department_id