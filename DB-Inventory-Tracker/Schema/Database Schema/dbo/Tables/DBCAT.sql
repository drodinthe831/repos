CREATE TABLE [dbo].[DBCAT] (
    [ID]              INT          IDENTITY (1, 1) NOT NULL,
    [Category]        VARCHAR (20) NULL,
    [DateAdded]       DATETIME     NOT NULL,
    [DateUpdated]     DATETIME     NULL,
    [fk_tbl_dbs_DBID] CHAR (36)    NOT NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_lu_SQLCATEGORY_Column]
    ON [dbo].[DBCAT]([fk_tbl_dbs_DBID] ASC);

