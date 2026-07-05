<<<<<<<< HEAD:Database/Database Schema/stage/Tables/STGDBDRV.sql
﻿CREATE TABLE [stg].[DBDRV] (
========
﻿CREATE TABLE [dbo].[DBDRV] (
>>>>>>>> 42a3d498df8fc34226e1f89bc2d16b739287fa3c:Database/Database Schema/dbo/Tables/DBDRV.sql
    [Id]                 INT          IDENTITY (1, 1) NOT NULL,
    [PullDate]           CHAR (8)    NOT NULL,
    [DriveLetter]        CHAR (2)     NOT NULL,
    [MediaType]          TINYINT      NOT NULL,
    [DriveDescription]   VARCHAR (20) NOT NULL,
    [VolumeName]         VARCHAR (20) NULL,
    [VolumeSerialNumber] VARCHAR (12) NOT NULL,
    [QuotasDisabled]     BIT          NOT NULL,
    [VolumeDirty]        BIT          NOT NULL,
    [Compressed]         BIT          NOT NULL,
    [FileSystem]         CHAR (4)     NOT NULL,
    [DriveSize]          BIGINT       NOT NULL,
    [FreeSpace]          BIGINT       NOT NULL,
    [DateAdded]          DATETIME     NOT NULL,
    [DateUpdated]        DATETIME     NULL,
    [fk_tbl_dbs_UUID]    CHAR (36)    NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

