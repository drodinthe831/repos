CREATE TABLE [dbo].[lkpDBPATCH] (
    [FullVersion]        VARCHAR (15)  NOT NULL,
    [MajorVersionNumber] SMALLINT      NOT NULL,
    [MinorVersionNumber] SMALLINT      NOT NULL,
    [MajorVersionName]   VARCHAR (20)  NOT NULL,
    [PatchTitle]         VARCHAR (255) NOT NULL,
    [PatchLevel]         VARCHAR (30)  NOT NULL,
    [Url]                VARCHAR (100) NULL,
    [PatchSupported]     VARCHAR (50)  NOT NULL,
    [PatchStatus]        VARCHAR (255) NOT NULL,
    [DateAdded]          DATETIME      NOT NULL,
    [DateUpdated]        DATETIME      NULL,
    CONSTRAINT [PK_lkpSQLPATCHES] PRIMARY KEY CLUSTERED ([FullVersion] ASC) WITH (IGNORE_DUP_KEY = ON)
);

