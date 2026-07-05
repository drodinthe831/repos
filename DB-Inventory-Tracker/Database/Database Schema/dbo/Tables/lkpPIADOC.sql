CREATE TABLE [dbo].[lkpPIADOC]
(
	[Id] INT NOT NULL PRIMARY KEY, 
    [PIA] BIT NULL, 
    [HomeRecord] NVARCHAR(MAX),
    [DateAdded] DATETIME NULL, 
    [DateUpdated] DATETIME NULL
)
