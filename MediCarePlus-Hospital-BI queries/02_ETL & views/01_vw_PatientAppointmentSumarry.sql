CREATE VIEW vw_PatientAppointmentSummary
AS
SELECT
    a.appointment_id,
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    d.first_name + ' ' + d.last_name AS DoctorName,
    dep.department_name,
    a.appointment_date,
    a.status,
    a.appointment_type
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
JOIN Departments dep ON d.department_id = dep.department_id;



Select * from vw_PatientAppointmentSummary