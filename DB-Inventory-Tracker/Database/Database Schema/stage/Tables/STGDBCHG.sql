CREATE TABLE stg.STGDBCHG
(
	 [Id] INT IDENTITY NOT NULL PRIMARY KEY,
	 PULLDT CHAR(10) NOT NULL,
	 DBGUID CHAR(36) NOT NULL,
	 DatabaseID int NOT NULL,
	 Databasename nvarchar(512),
	 Loginname nvarchar(512),
	 Hostname nvarchar(512),
	 Applicationname nvarchar(512),
	 Spid int,
	 Starttime datetime,
	 Endtime datetime,
	 EventClass int,
	 EventClassDesc VarChar(255),
	 ObjectType int,
	 ObjectTypeDesc VarChar(255),
	 ObjectID int,
	 ObjectName VarChar(255),
	 EventSubClass int
	 );

