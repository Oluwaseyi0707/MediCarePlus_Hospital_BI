CREATE PROCEDURE sp_GetPatientHistory
    @PatientID INT
AS
BEGIN
    SELECT
        mr.record_id,
        mr.record_date,
        mr.diagnosis_code,
        mr.diagnosis_description,
        mr.clinical_notes,
        mr.follow_up_required,
        mr.follow_up_date,
        d.first_name + ' ' + d.last_name AS DoctorName
    FROM MedicalRecords mr
    INNER JOIN Doctors d
        ON mr.doctor_id = d.doctor_id
    WHERE mr.patient_id = @PatientID
    ORDER BY mr.record_date DESC;
END;
GO


EXEC sp_GetPatientHistory @PatientID = 100;