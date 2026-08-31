CREATE FUNCTION fn_CalculateAge
(
    @DOB DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @Age INT;

    SET @Age = DATEDIFF(YEAR, @DOB, GETDATE());

    IF DATEADD(YEAR, @Age, @DOB) > GETDATE()
        SET @Age = @Age - 1;

    RETURN @Age;
END;
GO



SELECT
    patient_id,
    first_name,
    last_name,
    dbo.fn_CalculateAge(date_of_birth) AS Age
FROM Patients;