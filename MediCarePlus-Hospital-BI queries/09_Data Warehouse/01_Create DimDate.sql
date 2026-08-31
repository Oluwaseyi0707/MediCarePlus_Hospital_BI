USE MediCarePlus_DW;
GO

CREATE TABLE [dbo].[DimDate] (
    [date_key]          INT             NOT NULL,
    [date]              DATE            NOT NULL,
    [day]               TINYINT         NOT NULL,
    [month]             TINYINT         NOT NULL,
    [month_name]        NVARCHAR(20)    NOT NULL,
    [month_name_short]  NVARCHAR(5)     NOT NULL,
    [quarter]           TINYINT         NOT NULL,
    [quarter_name]      NVARCHAR(5)     NOT NULL,
    [year]              SMALLINT        NOT NULL,
    [weekday]           TINYINT         NOT NULL,
    [day_name]          NVARCHAR(20)    NOT NULL,
    [day_name_short]    NVARCHAR(5)     NOT NULL,
    [week_num]          TINYINT         NOT NULL,
    [is_weekend]        BIT             NOT NULL,
    CONSTRAINT [PK_DimDate] PRIMARY KEY CLUSTERED ([date_key] ASC)
);
GO

PRINT 'DimDate table created';
GO