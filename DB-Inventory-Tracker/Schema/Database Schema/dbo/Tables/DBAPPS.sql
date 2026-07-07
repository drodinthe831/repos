CREATE TABLE [dbo].[DBAPPS] (
    [ID]               INT           IDENTITY (1, 1) NOT NULL,
    [Application]      VARCHAR (100) NULL,
    [Description]      VARCHAR (MAX) NULL,
    [AppServer]        VARCHAR (100) NULL,
    [URL]              VARCHAR (150) NULL,
    [tmpLocat]         VARCHAR (MAX) NULL,
    [tmpOwner]         VARCHAR (MAX) NULL,
    [tmpSteward]       VARCHAR (MAX) NULL,
    [fk_inv_db_dbsID]  VARCHAR (36)  NULL,
    [fk_lkpPIIDATAID]  INT           NULL,
    [fk_lkpHOSTEDID]   INT           NULL,
    [fk_lkpACCESSID] INT           NULL,
    [fk_lkpVENDORID]   INT           NULL,
    [fk_lkpACTIVEID]   INT       NULL,
    [fk_lkpPIAID]      INT       NULL,
    [fk_lkpSORNID]     INT       NULL,
    [fk_lkpAPMSID]     INT       NULL,
    CONSTRAINT [FK_DBAPPS_lkpPIIDATA] FOREIGN KEY ([fk_lkpPIIDATAID]) REFERENCES [dbo].[lkpPIIDATA] ([Id]), 
    CONSTRAINT [FK_DBAPPS_lkpHOSTED] FOREIGN KEY ([fk_lkpHOSTEDID]) REFERENCES [dbo].[lkpHOSTED] ([Id]),
    CONSTRAINT [FK_DBAPPS_lkpACCESS] FOREIGN KEY ([fk_lkpACCESSID]) REFERENCES [dbo].[lkpACCESS] ([Id]), 
    CONSTRAINT [FK_DBAPPS_lkpVENDOR] FOREIGN KEY ([fk_lkpVENDORID]) REFERENCES [dbo].[lkpVENDOR] ([Id]), 
    CONSTRAINT [FK_DBAPPS_lkpACTIVE] FOREIGN KEY ([fk_lkpACTIVEID]) REFERENCES [dbo].[lkpACTIVE] ([Id]), 
    CONSTRAINT [FK_DBAPPS_lkpPIA] FOREIGN KEY ([fk_lkpPIAID]) REFERENCES [lkpPIA]([ID]), 
    CONSTRAINT [FK_DBAPPS_lkpSORN] FOREIGN KEY ([fk_lkpSORNID]) REFERENCES [dbo].[lkpSORN] ([Id]), 
    CONSTRAINT [FK_DBAPPS_lkpAPMS] FOREIGN KEY ([fk_lkpAPMSID]) REFERENCES [lkpAPMS]([ID])
);



