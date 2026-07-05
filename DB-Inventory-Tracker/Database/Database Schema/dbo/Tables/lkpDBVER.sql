CREATE TABLE [dbo].[lkpDBVER] (
    [ID]                  INT           IDENTITY (1, 1) NOT NULL,
    [SQLName]             VARCHAR (30)  NOT NULL,
    [SQLVersion]          CHAR (13)     NOT NULL,
    [MajorVersionNumber]  TINYINT       NULL,
    [MinorVersionNumber]  SMALLINT      NULL,
    [KB]                  VARCHAR (10)  NOT NULL,
    [KBURL]               VARCHAR (100) NULL,
    [ReleaseDate]         DATE          NULL,
    [ServicePack]         VARCHAR (100) NULL,
    [Level]               VARCHAR (100) NULL,
    [LevelDesc]           VARCHAR (100) NULL,
    [Notes]               VARCHAR (255) NULL,
    [SupportEndDate]      DATE          NULL,
    [ExtendedSupportDate] DATE          NULL,
    [DateAdded]           DATETIME      NOT NULL,
    [DateUpdated]         DATETIME      NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);




GO

