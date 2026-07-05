CREATE TABLE [dbo].[DBSITE] (
    [ID]                INT       IDENTITY (1, 1) NOT NULL,
    [lkplocationid]     TINYINT   NULL,
    [fk_tbl_dbs_DBUUID] CHAR (36) NOT NULL,
    [DateAdded]         DATETIME  NULL,
    [DateUpdated]       DATETIME  NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_lu_SQLLOCATION_tbl_DBINST]
    ON [dbo].[DBSITE]([fk_tbl_dbs_DBUUID] ASC);

