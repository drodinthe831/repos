CREATE TABLE [dbo].[lkpAPMS]
(
	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY, 
    [APMS] bit NULL,
	[DateAdded] datetime not null,
	[DateUpdated] datetime null
)
