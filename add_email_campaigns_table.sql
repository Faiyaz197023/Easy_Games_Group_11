-- Add EmailCampaigns table for email marketing functionality
-- This script adds the EmailCampaigns table to the existing database

-- Create EmailCampaigns table
CREATE TABLE [EmailCampaigns] (
    [Id] int NOT NULL IDENTITY,
    [Subject] nvarchar(200) NOT NULL,
    [Body] nvarchar(max) NOT NULL,
    [TargetTier] int NULL,
    [ShopId] int NULL,
    [SenderUserId] nvarchar(450) NOT NULL,
    [SenderEmail] nvarchar(256) NULL,
    [TotalRecipients] int NOT NULL,
    [SuccessfulSends] int NOT NULL,
    [FailedSends] int NOT NULL,
    [SentAt] datetime2 NOT NULL,
    [Notes] nvarchar(1000) NULL,
    CONSTRAINT [PK_EmailCampaigns] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_EmailCampaigns_Shops_ShopId] FOREIGN KEY ([ShopId]) REFERENCES [Shops] ([Id]) ON DELETE SET NULL
);

-- Create indexes for better performance
CREATE INDEX [IX_EmailCampaigns_SenderUserId] ON [EmailCampaigns] ([SenderUserId]);
CREATE INDEX [IX_EmailCampaigns_ShopId] ON [EmailCampaigns] ([ShopId]);
CREATE INDEX [IX_EmailCampaigns_TargetTier] ON [EmailCampaigns] ([TargetTier]);
CREATE INDEX [IX_EmailCampaigns_SentAt] ON [EmailCampaigns] ([SentAt]);

-- Insert a record into the __EFMigrationsHistory table to mark the migration as applied
INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES ('20251017033349_AddEmailMarketing', '9.0.0');

PRINT 'EmailCampaigns table created successfully!';
