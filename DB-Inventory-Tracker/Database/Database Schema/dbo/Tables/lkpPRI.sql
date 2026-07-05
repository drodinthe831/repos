CREATE TABLE [dbo].[lkpPRIORITY] (
    [ID]            INT          IDENTITY (1, 1) NOT NULL,
    [PriorityLevel] VARCHAR (15) NOT NULL,
    [RPO]           INT          NOT NULL,
    [RTO]           INT          NOT NULL,
    [DateAdded]     DATETIME     NOT NULL,
    [DateUpdated]   DATETIME     NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

