CREATE TABLE [dbo].[DimTime] (
    [TimeKey]        INT         NOT NULL,
    [TimeAltKey]     TIME (0)    NULL,
    [HourOfDay]      TINYINT     NULL,
    [MinuteOfHour]   TINYINT     NULL,
    [SecondOfMinute] TINYINT     NULL,
    [TimeString]     VARCHAR (8) NULL,
    CONSTRAINT [PK_DimTime] PRIMARY KEY CLUSTERED ([TimeKey] ASC)
);

