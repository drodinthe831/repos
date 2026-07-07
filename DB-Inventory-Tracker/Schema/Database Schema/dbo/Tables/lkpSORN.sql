CREATE TABLE [dbo].[lkpSORN]
(

	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
	SORN bit not null,
	[DateAdded] datetime not null,
	[DateUpdated] datetime null
)


