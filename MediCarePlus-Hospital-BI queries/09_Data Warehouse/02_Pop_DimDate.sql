USE MediCarePlus_DW;
GO

DECLARE @StartDate DATE = '2023-01-01';
DECLARE @EndDate DATE = '2027-12-31';
DECLARE @CurrentDate DATE = @StartDate;

WHILE @CurrentDate <= @EndDate
BEGIN
    INSERT INTO [dbo].[DimDate] (
        date_key, date, day, month, month_name,
        month_name_short, quarter, quarter_name,
        year, weekday, day_name, day_name_short,
        week_num, is_weekend
    )
    VALUES (
        CAST(FORMAT(@CurrentDate, 'yyyyMMdd') AS INT),
        @CurrentDate,
        DAY(@CurrentDate),
        MONTH(@CurrentDate),
        DATENAME(MONTH, @CurrentDate),
        LEFT(DATENAME(MONTH, @CurrentDate), 3),
        DATEPART(QUARTER, @CurrentDate),
        'Q' + CAST(DATEPART(QUARTER, @CurrentDate) AS NVARCHAR),
        YEAR(@CurrentDate),
        DATEPART(WEEKDAY, @CurrentDate),
        DATENAME(WEEKDAY, @CurrentDate),
        LEFT(DATENAME(WEEKDAY, @CurrentDate), 3),
        DATEPART(WEEK, @CurrentDate),
        CASE WHEN DATEPART(WEEKDAY, @CurrentDate) IN (1,7) THEN 1 ELSE 0 END
    );
    SET @CurrentDate = DATEADD(DAY, 1, @CurrentDate);
END;
GO

PRINT 'DimDate populated with ' + 
      CAST((SELECT COUNT(*) FROM DimDate) AS VARCHAR) + ' rows';
GO