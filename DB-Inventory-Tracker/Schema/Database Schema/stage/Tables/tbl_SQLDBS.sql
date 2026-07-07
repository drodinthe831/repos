<<<<<<< HEAD:Database/Database Schema/stage/Tables/tbl_SQLDBS.sql
﻿CREATE TABLE [stage].[tbl_SQLDBS] (
=======
﻿CREATE TABLE [dbo].[DBDREP] (
>>>>>>> Resync:Database/Database Schema/dbo/Tables/DBDREP.sql
    [ID]                INT             IDENTITY (1, 1) NOT NULL,
    [PullDate]          CHAR (8)       NOT NULL,
    [DBName]            VARCHAR (100)   NOT NULL,
    [CreateDate]        DATETIME        NOT NULL,
    [DBOwner]           VARCHAR (30)    NULL,
    [PrimaryFilePath]   VARCHAR (100)   NOT NULL,
    [RecoveryModel]     VARCHAR (10)    NOT NULL,
    [LastBackupDate]    DATETIME        NOT NULL,
    [DBSize]            DECIMAL (10, 2) NOT NULL,
    [DataSpaceUsage]    BIGINT          NOT NULL,
    [SpaceAvailable]    BIGINT          NOT NULL,
    [DBStatus]          VARCHAR (20)    NOT NULL,
    [EncryptionEnabled]   VARCHAR(5)  NOT NULL,
    [DBSUBID]           INT             NOT NULL,
    [DateAdded]         DATETIME        NOT NULL,
    [DateUpdated]       DATETIME        NULL,
    [fk_tbl_dbs_DBID]   CHAR (36)       NOT NULL,
    [fk_tbl_dbs_TYPEID] INT             NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

