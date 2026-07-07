CREATE TABLE [dbo].[DBLGIN] (
    [ID]                INT             IDENTITY (1, 1) NOT NULL,
    [PullDate]          CHAR (8)       NOT NULL,
    [Login]            VARCHAR (50)   NOT NULL,
    [CreateDate]        DATETIME        NOT NULL,
    [LastModified]       DATETIME        NULL,
    [HasAccess]           bit NULL,
    [LoginID]             INT NULL, 
    [IsDisabled]    bit NULL,
    [IsLocked] bit NULL,
    [IsPasswordExpired] bit NULL,
    [IsSystemObject] bit NULL,
    [LoginType] varchar(30) NULL,
    [PasswordExpirationEnabled] bit NULL,
    [WindowsLoginAccessType] varchar(20) null, 
    [PasswordPolicyEnforced] bit null,
    [DateAdded] DATETIME NOT NULL DEFAULT GetDate(), 
    [DateUpdated] DATETIME NULL, 
    [fk_tbl_dbs_InstGuid]         CHAR (36)       NOT NULL
    PRIMARY KEY CLUSTERED ([ID] ASC)
);