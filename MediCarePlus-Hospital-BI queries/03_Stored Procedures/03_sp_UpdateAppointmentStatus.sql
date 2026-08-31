CREATE PROCEDURE sp_UpdateAppointmentStatus
    @AppointmentID INT,
    @NewStatus NVARCHAR(20)
AS
BEGIN
    UPDATE Appointments
    SET status = @NewStatus
    WHERE appointment_id = @AppointmentID;

    SELECT *
    FROM Appointments
    WHERE appointment_id = @AppointmentID;
END;
GO



EXEC sp_UpdateAppointmentStatus
    @AppointmentID = 1,
    @NewStatus = 'Completed';