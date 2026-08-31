CREATE VIEW vw_MedicalRecordSummary
AS
SELECT
    mr.record_id,
    mr.record_date,
    p.patient_id,
    p.first_name + ' ' + p.last_name AS PatientName,
    d.doctor_id,
    d.first_name + ' ' + d.last_name AS DoctorName,
    mr.diagnosis_code,
    mr.diagnosis_description,
    mr.follow_up_required,
    mr.follow_up_date
FROM MedicalRecords mr
INNER JOIN Patients p
    ON mr.patient_id = p.patient_id
INNER JOIN Doctors d
    ON mr.doctor_id = d.doctor_id;
GO