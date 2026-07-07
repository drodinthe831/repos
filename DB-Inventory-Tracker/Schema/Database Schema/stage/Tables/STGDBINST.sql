<<<<<<<< HEAD:Database/Database Schema/stage/Tables/STGDBINST.sql
﻿CREATE TABLE [stg].[DBINST] (
========
﻿CREATE TABLE [dbo].[DBINST] (
>>>>>>>> 42a3d498df8fc34226e1f89bc2d16b739287fa3c:Database/Database Schema/dbo/Tables/DBINST.sql
    [ID]                 INT          IDENTITY (1, 1) NOT NULL,
    [PullDate]           CHAR (8)    NOT NULL,
    [UUID]               CHAR (36)    NOT NULL,
    [DBID]               CHAR (36)    NOT NULL,
    [ComputerName]       VARCHAR (20) NOT NULL,
    [Instance]           VARCHAR (30) NOT NULL,
    [SQLVersion]         CHAR (15)    NOT NULL,
    [SQLEdition]         VARCHAR (50) NOT NULL,
    [Processors]         INT          NOT NULL,
    [ResourceLastUpdate] DATE         NOT NULL,
    [Platform]           VARCHAR (12) NOT NULL,
    [OSVersion]          VARCHAR (12) NOT NULL,
    [PhysicalMemoryInGB] INT          NOT NULL,
    [DateAdded]          DATETIME     NOT NULL,
    [DateUpdated]        DATETIME     NULL,
<<<<<<<< HEAD:Database/Database Schema/stage/Tables/STGDBINST.sql
    PRIMARY KEY CLUSTERED ([ID] ASC));
========
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

>>>>>>>> 42a3d498df8fc34226e1f89bc2d16b739287fa3c:Database/Database Schema/dbo/Tables/DBINST.sql

GO
CREATE NONCLUSTERED INDEX [IX_tbl_SQLINST_DBID]
    ON [dbo].[DBINST]([DBID] ASC, [PullDate] ASC);

<<<<<<<< HEAD:Database/Database Schema/stage/Tables/STGDBINST.sql
CREATE INDEX [IX_tbl_SQLINST_DBID] ON [stg].[DBINST] ([DBID],[PullDate])

GO
========
>>>>>>>> 42a3d498df8fc34226e1f89bc2d16b739287fa3c:Database/Database Schema/dbo/Tables/DBINST.sql
