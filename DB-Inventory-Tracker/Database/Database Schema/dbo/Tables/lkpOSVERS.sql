CREATE TABLE [dbo].[lkpOSVERS] (
    [ID]        INT            IDENTITY (1, 1) NOT NULL,
    [OSVersion] VARCHAR (12)   NOT NULL,
    [OSEdition] VARCHAR (30)   NOT NULL,
    [MainstreamSupport]       DATE           NOT NULL,
    [ExtendedSupport]       DATE           NOT NULL,
	[DateAdded]       DATETIME       NOT NULL,
    [DateUpdated]     DATETIME       NULL,
    [Status]    VARCHAR (50)   NULL,
    [Supported] BIT NOT NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC));
