-- Add AuditLogs table for audit logging functionality
-- This script adds the AuditLogs table to the existing database

-- Check if AuditLogs table already exists
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='AuditLogs' AND xtype='U')
BEGIN
    -- Create AuditLogs table
    CREATE TABLE [AuditLogs] (
        [Id] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [UserEmail] nvarchar(256) NULL,
        [Action] nvarchar(100) NOT NULL,
        [EntityType] nvarchar(50) NOT NULL,
        [EntityId] int NULL,
        [ShopId] int NULL,
        [Details] nvarchar(2000) NULL,
        [OldValue] nvarchar(1000) NULL,
        [NewValue] nvarchar(1000) NULL,
        [IpAddress] nvarchar(45) NULL,
        [UserAgent] nvarchar(500) NULL,
        [Timestamp] datetime2 NOT NULL,
        CONSTRAINT [PK_AuditLogs] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AuditLogs_Shops_ShopId] FOREIGN KEY ([ShopId]) REFERENCES [Shops] ([Id]) ON DELETE SET NULL
    );

    -- Create indexes for better performance
    CREATE INDEX [IX_AuditLogs_UserId] ON [AuditLogs] ([UserId]);
    CREATE INDEX [IX_AuditLogs_ShopId] ON [AuditLogs] ([ShopId]);
    CREATE INDEX [IX_AuditLogs_Action] ON [AuditLogs] ([Action]);
    CREATE INDEX [IX_AuditLogs_EntityType] ON [AuditLogs] ([EntityType]);
    CREATE INDEX [IX_AuditLogs_Timestamp] ON [AuditLogs] ([Timestamp]);
    CREATE INDEX [IX_AuditLogs_EntityType_EntityId] ON [AuditLogs] ([EntityType], [EntityId]);

    PRINT 'AuditLogs table created successfully!';
END
ELSE
BEGIN
    PRINT 'AuditLogs table already exists.';
END
