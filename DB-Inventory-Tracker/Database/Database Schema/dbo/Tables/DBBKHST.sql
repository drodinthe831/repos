CREATE TABLE [dbo].[DBBKHST] (
    [ID]                INT             IDENTITY (1, 1) NOT NULL,
    [PullDate]          CHAR (8)        NOT NULL,
    [SetType]           VARCHAR (30)   NOT NULL,
    [StartDate]         DATETIME        NOT NULL,
    [FinishDate]        DATETIME        NOT NULL,
    [ExpirationDate]    DATETIME        NULL,
    [DBName]            VARCHAR (30)    NOT NULL,
    [ServerName]        VARCHAR (30)    NOT NULL,
    [MachineName]       VARCHAR (30)    NOT NULL,
    [UserName]          VARCHAR (30)    NOT NULL,
    [DateAdded]         DATETIME        NOT NULL DEFAULT GetDate(),
    [DateUpdated]       DATETIME        NULL,
    [BackupSetGuid]     CHAR (36)       NOT NULL,
    [fk_tbl_dbs_DBGuid] CHAR (36)       NOT NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);