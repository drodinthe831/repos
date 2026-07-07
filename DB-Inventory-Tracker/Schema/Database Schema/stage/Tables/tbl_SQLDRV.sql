CREATE TABLE [stage].[tbl_SQLDRV] (
    [Id]                 INT          IDENTITY (1, 1) NOT NULL,
    [PullDate]           CHAR (10)    NOT NULL,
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

