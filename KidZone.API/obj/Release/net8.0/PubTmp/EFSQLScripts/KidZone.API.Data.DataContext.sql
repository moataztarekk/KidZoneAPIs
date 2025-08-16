IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] nvarchar(450) NOT NULL,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] nvarchar(450) NOT NULL,
        [FullName] nvarchar(max) NOT NULL,
        [Gender] nvarchar(max) NULL,
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Categories] (
        [CategoryID] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Contents] (
        [ContentID] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NULL,
        [ContentType] int NOT NULL,
        CONSTRAINT [PK_Contents] PRIMARY KEY ([ContentID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [SubscriptionPlans] (
        [ID] int NOT NULL IDENTITY,
        [Name] nvarchar(max) NOT NULL,
        [Price] decimal(10,2) NOT NULL,
        [DurationInMonths] int NOT NULL,
        CONSTRAINT [PK_SubscriptionPlans] PRIMARY KEY ([ID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(450) NOT NULL,
        [ProviderKey] nvarchar(450) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] nvarchar(450) NOT NULL,
        [RoleId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] nvarchar(450) NOT NULL,
        [LoginProvider] nvarchar(450) NOT NULL,
        [Name] nvarchar(450) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Children] (
        [ChildID] int NOT NULL IDENTITY,
        [FName] nvarchar(20) NOT NULL,
        [LName] nvarchar(max) NULL,
        [Age_Group] int NOT NULL,
        [AvatarUrl] nvarchar(max) NULL,
        [ParentID] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_Children] PRIMARY KEY ([ChildID]),
        CONSTRAINT [FK_Children_AspNetUsers_ParentID] FOREIGN KEY ([ParentID]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Comments] (
        [CommentID] int NOT NULL IDENTITY,
        [TextComment] nvarchar(max) NOT NULL,
        [CommentDate] datetime2 NOT NULL,
        [UserID] nvarchar(450) NOT NULL,
        [ContentID] int NOT NULL,
        CONSTRAINT [PK_Comments] PRIMARY KEY ([CommentID]),
        CONSTRAINT [FK_Comments_AspNetUsers_UserID] FOREIGN KEY ([UserID]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Comments_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [ContentCategories] (
        [ContentID] int NOT NULL,
        [CategoryID] int NOT NULL,
        CONSTRAINT [PK_ContentCategories] PRIMARY KEY ([ContentID], [CategoryID]),
        CONSTRAINT [FK_ContentCategories_Categories_CategoryID] FOREIGN KEY ([CategoryID]) REFERENCES [Categories] ([CategoryID]) ON DELETE CASCADE,
        CONSTRAINT [FK_ContentCategories_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Ratings] (
        [RatingID] int NOT NULL IDENTITY,
        [Type] int NOT NULL,
        [UserID] nvarchar(450) NOT NULL,
        [ContentID] int NOT NULL,
        CONSTRAINT [PK_Ratings] PRIMARY KEY ([RatingID]),
        CONSTRAINT [FK_Ratings_AspNetUsers_UserID] FOREIGN KEY ([UserID]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Ratings_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Stories] (
        [StoryID] int NOT NULL IDENTITY,
        [Text_Content] nvarchar(max) NOT NULL,
        [ImgUrl] nvarchar(max) NULL,
        [ContentID] int NOT NULL,
        CONSTRAINT [PK_Stories] PRIMARY KEY ([StoryID]),
        CONSTRAINT [FK_Stories_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Videos] (
        [VideoID] int NOT NULL IDENTITY,
        [Url] nvarchar(max) NOT NULL,
        [Duration] time NULL,
        [ContentID] int NOT NULL,
        CONSTRAINT [PK_Videos] PRIMARY KEY ([VideoID]),
        CONSTRAINT [FK_Videos_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [UserSubscriptions] (
        [ID] int NOT NULL IDENTITY,
        [UserID] nvarchar(450) NOT NULL,
        [Sub_Plan_ID] int NOT NULL,
        [Status] int NOT NULL,
        [Start_Date] datetime2 NULL,
        [End_Date] datetime2 NULL,
        CONSTRAINT [PK_UserSubscriptions] PRIMARY KEY ([ID]),
        CONSTRAINT [FK_UserSubscriptions_AspNetUsers_UserID] FOREIGN KEY ([UserID]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_UserSubscriptions_SubscriptionPlans_Sub_Plan_ID] FOREIGN KEY ([Sub_Plan_ID]) REFERENCES [SubscriptionPlans] ([ID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Favorites] (
        [ID] int NOT NULL IDENTITY,
        [UserID] nvarchar(450) NULL,
        [ChildID] int NULL,
        [ContentID] int NOT NULL,
        CONSTRAINT [PK_Favorites] PRIMARY KEY ([ID]),
        CONSTRAINT [FK_Favorites_AspNetUsers_UserID] FOREIGN KEY ([UserID]) REFERENCES [AspNetUsers] ([Id]),
        CONSTRAINT [FK_Favorites_Children_ChildID] FOREIGN KEY ([ChildID]) REFERENCES [Children] ([ChildID]),
        CONSTRAINT [FK_Favorites_Contents_ContentID] FOREIGN KEY ([ContentID]) REFERENCES [Contents] ([ContentID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE TABLE [Payments] (
        [ID] int NOT NULL IDENTITY,
        [Amount] decimal(10,2) NOT NULL,
        [Method] int NOT NULL,
        [Status] int NOT NULL,
        [Date] datetime2 NOT NULL,
        [User_Sub_ID] int NOT NULL,
        CONSTRAINT [PK_Payments] PRIMARY KEY ([ID]),
        CONSTRAINT [FK_Payments_UserSubscriptions_User_Sub_ID] FOREIGN KEY ([User_Sub_ID]) REFERENCES [UserSubscriptions] ([ID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Children_ParentID] ON [Children] ([ParentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Comments_ContentID] ON [Comments] ([ContentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Comments_UserID] ON [Comments] ([UserID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_ContentCategories_CategoryID] ON [ContentCategories] ([CategoryID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Favorites_ChildID] ON [Favorites] ([ChildID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Favorites_ContentID] ON [Favorites] ([ContentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Favorites_UserID] ON [Favorites] ([UserID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Payments_User_Sub_ID] ON [Payments] ([User_Sub_ID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Ratings_ContentID] ON [Ratings] ([ContentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_Ratings_UserID] ON [Ratings] ([UserID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Stories_ContentID] ON [Stories] ([ContentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_UserSubscriptions_Sub_Plan_ID] ON [UserSubscriptions] ([Sub_Plan_ID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE INDEX [IX_UserSubscriptions_UserID] ON [UserSubscriptions] ([UserID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Videos_ContentID] ON [Videos] ([ContentID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250807230933_V01'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20250807230933_V01', N'8.0.16');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808003619_V02'
)
BEGIN
    DECLARE @var0 sysname;
    SELECT @var0 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Children]') AND [c].[name] = N'Age_Group');
    IF @var0 IS NOT NULL EXEC(N'ALTER TABLE [Children] DROP CONSTRAINT [' + @var0 + '];');
    ALTER TABLE [Children] DROP COLUMN [Age_Group];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808003619_V02'
)
BEGIN
    ALTER TABLE [Contents] ADD [AgeGroup] int NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808003619_V02'
)
BEGIN
    ALTER TABLE [Contents] ADD [CreatedAt] datetime2 NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808003619_V02'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20250808003619_V02', N'8.0.16');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808035934_V03'
)
BEGIN
    ALTER TABLE [Favorites] DROP CONSTRAINT [FK_Favorites_AspNetUsers_UserID];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808035934_V03'
)
BEGIN
    DROP INDEX [IX_Favorites_UserID] ON [Favorites];
    DECLARE @var1 sysname;
    SELECT @var1 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Favorites]') AND [c].[name] = N'UserID');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [Favorites] DROP CONSTRAINT [' + @var1 + '];');
    EXEC(N'UPDATE [Favorites] SET [UserID] = N'''' WHERE [UserID] IS NULL');
    ALTER TABLE [Favorites] ALTER COLUMN [UserID] nvarchar(450) NOT NULL;
    ALTER TABLE [Favorites] ADD DEFAULT N'' FOR [UserID];
    CREATE INDEX [IX_Favorites_UserID] ON [Favorites] ([UserID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808035934_V03'
)
BEGIN
    ALTER TABLE [Favorites] ADD CONSTRAINT [FK_Favorites_AspNetUsers_UserID] FOREIGN KEY ([UserID]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808035934_V03'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20250808035934_V03', N'8.0.16');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808055651_V05'
)
BEGIN
    DECLARE @var2 sysname;
    SELECT @var2 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Contents]') AND [c].[name] = N'AgeGroup');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [Contents] DROP CONSTRAINT [' + @var2 + '];');
    ALTER TABLE [Contents] DROP COLUMN [AgeGroup];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20250808055651_V05'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20250808055651_V05', N'8.0.16');
END;
GO

COMMIT;
GO

