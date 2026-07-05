CREATE TABLE [dbo].[lkpVENDOR]
(
	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY, 
    [Vendor] NCHAR(50) NULL,
	[DateAdded] datetime not null,
	[DateUpdated] datetime null
)
