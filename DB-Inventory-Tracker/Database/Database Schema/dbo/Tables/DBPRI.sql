CREATE TABLE [dbo].[DBPRI] (
    [ID]               INT          IDENTITY (1, 1) NOT NULL,
    [DateAdded]       DATETIME       NOT NULL,
    [DateUpdated]     DATETIME       NULL, 
    [fk_tbl_dbs_PRIID] INT NOT NULL,
    [fk_tbl_dbs_DBID] CHAR(36) NOT NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC), 
    CONSTRAINT [FK_lu_SQLPRIORITY_lu_PRIORITY] FOREIGN KEY ([fk_tbl_dbs_PRIID]) REFERENCES [lkpPRIORITY]([ID]));

