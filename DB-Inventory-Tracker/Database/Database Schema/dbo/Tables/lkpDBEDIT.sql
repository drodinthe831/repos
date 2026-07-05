CREATE TABLE [dbo].[lkpSQLEDITION] (
    [ID]          INT          IDENTITY (1, 1) NOT NULL,
    [Edition]     VARCHAR (50) NULL,
    [LicenseType] VARCHAR (20) NULL,
    [PerProc]     INT          NULL,
    [PerCore]     INT          NULL,
    [MinCore]     INT          NULL,
    [MaxCore]     INT          NULL,
    [MaxMemGB]    INT          NULL,
    [DateAdded]   DATETIME     NOT NULL,
    [DateUpdated] DATETIME     NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

