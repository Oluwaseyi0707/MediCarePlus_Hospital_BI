USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[DimPatients] (
    patient_id, first_name, last_name, full_name,
    date_of_birth, gender, blood_group,
    phone_number, email, address, city,
    national_id, registration_date, is_active
)
SELECT
    patient_id,
    first_name,
    last_name,
    first_name + ' ' + last_name,
    date_of_birth,
    gender,
    blood_group,
    phone_number,
    email,
    address,
    city,
    national_id,
    registration_date,
    is_active
FROM [MediCarePlus].[dbo].[Patients];
GO

PRINT 'DimPatients loaded with ' +
      CAST((SELECT COUNT(*) FROM DimPatients) AS VARCHAR) + ' rows';
GO