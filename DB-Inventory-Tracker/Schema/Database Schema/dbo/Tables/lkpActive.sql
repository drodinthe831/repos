CREATE TABLE [dbo].[lkpACTIVE]
(
	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
	[Active] bit not null,
	[DateAdded] datetime not null,
	[DateUpdated] datetime null
)
