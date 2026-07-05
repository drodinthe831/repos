CREATE TABLE [dbo].[lkpDBTYPE] (
    [ID]          INT          IDENTITY (1, 1) NOT NULL,
    [DBType]      VARCHAR (20) NOT NULL,
    [DateAdded]   DATETIME     NOT NULL,
    [DateUpdated] DATETIME     NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);