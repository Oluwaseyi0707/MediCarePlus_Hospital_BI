USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[DimDoctors] (
    doctor_id, first_name, last_name, full_name,
    specialization, department_id, department_name,
    email, phone_number, license_number,
    years_experience, hire_date, is_active
)
SELECT
    d.doctor_id,
    d.first_name,
    d.last_name,
    d.first_name + ' ' + d.last_name,
    d.specialization,
    d.department_id,
    dep.department_name,
    d.email,
    d.phone_number,
    d.license_number,
    d.years_experience,
    d.hire_date,
    d.is_active
FROM [MediCarePlus].[dbo].[Doctors] d
JOIN [MediCarePlus].[dbo].[Departments] dep
    ON d.department_id = dep.department_id;
GO

PRINT 'DimDoctors loaded with ' +
      CAST((SELECT COUNT(*) FROM DimDoctors) AS VARCHAR) + ' rows';
GO