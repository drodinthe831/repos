CREATE TABLE [dbo].[DBACCESS] (
    [ID]                INT             IDENTITY (1, 1) NOT NULL,
    [PullDate]          CHAR (8)       NOT NULL,
    [DBID] INT NOT NULL,
    [LoginName]            VARCHAR (50)    NULL,
    [LoginType]            VARCHAR (50)    NULL,
    [DatabaseUserName]            VARCHAR (50)    NULL,
    [DBRole]            VARCHAR (50)    NULL,
    [PermissionType]            VARCHAR (50)    NULL,
    [PermissionState]            VARCHAR (50)    NULL,
    [DatabaseName]            VARCHAR (50)    NULL,
    [ObjectName]          VARCHAR (150)    NULL,
    [ObjectType]            VARCHAR (50)    NULL,
    [ColumnName]            VARCHAR (50)    NULL,
    [Item]            INT    NULL,
    [DateAdded] DATETIME NOT NULL DEFAULT GetDate(), 
    [DateUpdated] DATETIME NULL, 
    [fk_tbl_dbs_InstGuid]         CHAR (36)       NOT NULL
    PRIMARY KEY CLUSTERED ([ID] ASC)
);