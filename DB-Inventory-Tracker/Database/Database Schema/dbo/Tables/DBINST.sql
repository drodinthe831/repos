CREATE TABLE [dbo].[DBINST] (
    [ID]                 INT          IDENTITY (1, 1) NOT NULL,
    [PullDate]           CHAR (8)    NOT NULL,
    [UUID]               CHAR (36)    NOT NULL,
    [InstGuid]           CHAR (36)    NOT NULL,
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
    PRIMARY KEY CLUSTERED ([ID] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_tbl_SQLINST_DBID]
    ON [dbo].[DBINST]([InstGuid] ASC, [PullDate] ASC);

