CREATE TABLE [dbo].[lkpLOCATIONS] (
    [ID]          INT             IDENTITY (1, 1) NOT NULL,
    [Priority]    VARCHAR (20)    NOT NULL,
    [Location]    VARCHAR (MAX)   NOT NULL,
    [Latitude]    DECIMAL (18, 6) NOT NULL,
    [Longitude]   DECIMAL (18, 6) NOT NULL,
    [DateAdded]   DATETIME        NOT NULL,
    [DateUpdated] DATETIME        NULL,
    CONSTRAINT [PK_lkpLOCATION] PRIMARY KEY CLUSTERED ([ID] ASC)
);

