CREATE TABLE [dbo].[DBDEPT] (
    [ID]              INT           IDENTITY (1, 1) NOT NULL,
    [Purpose]         VARCHAR (255) NULL,
    [Department]      VARCHAR (50)  NULL,
    [DateAdded]       DATETIME      NOT NULL,
    [DateUpdated]     DATETIME      NULL,
    [fk_tbl_dbs_DBID] CHAR (36)     NOT NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_lkpSQLAPP_fk_tbl_dbs_DBID]
    ON [dbo].[DBDEPT]([fk_tbl_dbs_DBID] ASC);

