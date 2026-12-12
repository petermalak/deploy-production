-- Add missing tables, indexes, foreign keys, and views to the existing production schema.
-- Existing tables, views, indexes, and constraints are left unchanged.
-- A table or view is created only when that name is not already used.
-- This script does not create a new database.
-- Run it against the existing production database.

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Articles')
)
BEGIN
CREATE TABLE [Articles] (
    [ArticleId] CHAR(36) NOT NULL,
    [ArticleTitleAR] NVARCHAR(MAX) NULL,
    [ArticleTitleEN] NVARCHAR(MAX) NULL,
    [ArticleDescriptionAR] NVARCHAR(MAX) NULL,
    [ArticleDescriptionEN] NVARCHAR(MAX) NULL,
    [ImageId] CHAR(36) NULL,
    [SpecialistId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Articles] PRIMARY KEY ([ArticleId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetRoleClaims')
)
BEGIN
CREATE TABLE [AspNetRoleClaims] (
    [Id] INT IDENTITY(1,1) NOT NULL,
    [ClaimType] NVARCHAR(MAX) NULL,
    [ClaimValue] NVARCHAR(MAX) NULL,
    [RoleId] CHAR(36) NOT NULL,
    CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetRoles')
)
BEGIN
CREATE TABLE [AspNetRoles] (
    [Id] CHAR(36) NOT NULL,
    [ConcurrencyStamp] NVARCHAR(MAX) NULL,
    [Name] NVARCHAR(256) NULL,
    [NormalizedName] NVARCHAR(256) NULL,
    [CreatedOn] DATETIME2(3) NULL,
    [ModifiedOn] DATETIME2(3) NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedBy] CHAR(36) NULL,
    [StatusCode] BIT NULL,
    CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetUserClaims')
)
BEGIN
CREATE TABLE [AspNetUserClaims] (
    [Id] INT IDENTITY(1,1) NOT NULL,
    [ClaimType] NVARCHAR(MAX) NULL,
    [ClaimValue] NVARCHAR(MAX) NULL,
    [UserId] CHAR(36) NOT NULL,
    CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetUserLogins')
)
BEGIN
CREATE TABLE [AspNetUserLogins] (
    [LoginProvider] NVARCHAR(191) NOT NULL,
    [ProviderKey] NVARCHAR(191) NOT NULL,
    [ProviderDisplayName] NVARCHAR(MAX) NULL,
    [UserId] CHAR(36) NOT NULL,
    CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetUserRoles')
)
BEGIN
CREATE TABLE [AspNetUserRoles] (
    [UserId] CHAR(36) NOT NULL,
    [RoleId] CHAR(36) NOT NULL,
    CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetUserTokens')
)
BEGIN
CREATE TABLE [AspNetUserTokens] (
    [UserId] CHAR(36) NOT NULL,
    [LoginProvider] NVARCHAR(191) NOT NULL,
    [Name] NVARCHAR(191) NOT NULL,
    [Value] NVARCHAR(MAX) NULL,
    CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'AspNetUsers')
)
BEGIN
CREATE TABLE [AspNetUsers] (
    [Id] CHAR(36) NOT NULL,
    [AccessFailedCount] INT NOT NULL,
    [AccountId] CHAR(36) NULL,
    [ConcurrencyStamp] NVARCHAR(MAX) NULL,
    [Email] NVARCHAR(256) NULL,
    [EmailConfirmed] BIT NOT NULL,
    [LockoutEnabled] BIT NOT NULL,
    [LockoutEnd] NVARCHAR(50) NULL,
    [NormalizedEmail] NVARCHAR(256) NULL,
    [NormalizedUserName] NVARCHAR(256) NULL,
    [PasswordHash] NVARCHAR(MAX) NULL,
    [PhoneNumber] NVARCHAR(MAX) NULL,
    [PhoneNumberConfirmed] BIT NOT NULL,
    [SecurityStamp] NVARCHAR(MAX) NULL,
    [TwoFactorEnabled] BIT NOT NULL,
    [UserName] NVARCHAR(256) NULL,
    [StatusCode] BIT NULL,
    CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Children')
)
BEGIN
CREATE TABLE [Children] (
    [ChildId] CHAR(36) NOT NULL,
    [FirstName] NVARCHAR(MAX) NOT NULL,
    [MiddleName] NVARCHAR(MAX) NULL,
    [LastName] NVARCHAR(MAX) NOT NULL,
    [BirthDate] DATE NOT NULL,
    [DisabilityType] NVARCHAR(MAX) NOT NULL,
    [ImageId] CHAR(36) NULL,
    [ParentId] CHAR(36) NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_Children] PRIMARY KEY ([ChildId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Consultations')
)
BEGIN
CREATE TABLE [Consultations] (
    [ConsultationId] CHAR(36) NOT NULL,
    [ConsultationTitle] NVARCHAR(MAX) NOT NULL,
    [ConsultationDescription] NVARCHAR(MAX) NOT NULL,
    [IsFAQ] BIT NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_Consultations] PRIMARY KEY ([ConsultationId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ContactInfo')
)
BEGIN
CREATE TABLE [ContactInfo] (
    [ContactId] CHAR(36) NOT NULL,
    [Address1] NVARCHAR(MAX) NULL,
    [Address2] NVARCHAR(MAX) NULL,
    [City] NVARCHAR(MAX) NULL,
    [Phone1] NVARCHAR(MAX) NOT NULL,
    [Phone2] NVARCHAR(MAX) NULL,
    [Email] NVARCHAR(MAX) NULL,
    [WhatsApp] NVARCHAR(MAX) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [SpecialistWorkField] NVARCHAR(MAX) NULL,
    [SpecialistQualifications] NVARCHAR(MAX) NULL,
    [SpecialistOccupation] NVARCHAR(MAX) NULL,
    [MemberPassword] NVARCHAR(MAX) NULL,
    [MembershipType] NVARCHAR(MAX) NULL,
    [ChildFirstName] NVARCHAR(MAX) NULL,
    [ChildLastName] NVARCHAR(MAX) NULL,
    [ChildGender] NVARCHAR(MAX) NULL,
    [ChildDisabilityType] NVARCHAR(MAX) NULL,
    [ParentFullName] NVARCHAR(MAX) NULL,
    [ParentQualifications] NVARCHAR(MAX) NULL,
    [ParentRelationWithChild] NVARCHAR(MAX) NULL,
    [SpecialistFullName] NVARCHAR(MAX) NULL,
    [SpecialistGovernorate] NVARCHAR(MAX) NULL,
    [TraineeFullName] NVARCHAR(MAX) NULL,
    [TraineeGovernorate] NVARCHAR(MAX) NULL,
    [TraineeWorkField] NVARCHAR(MAX) NULL,
    [TraineeQualifications] NVARCHAR(MAX) NULL,
    [TraineeOccupation] NVARCHAR(MAX) NULL,
    [ParentNumberOfFamilyMembers] NVARCHAR(MAX) NULL,
    [ParentSocialCondition] NVARCHAR(MAX) NULL,
    [ParentIsHavingOtherFamilyDisabilities] NVARCHAR(MAX) NULL,
    [ParentRelationWithOtherFamitlyDisabilities] NVARCHAR(MAX) NULL,
    [ParentHowknewAboutUs] NVARCHAR(MAX) NULL,
    [ParentSupportQuestions] NVARCHAR(MAX) NULL,
    [ParentSubjectSuggestions] NVARCHAR(MAX) NULL,
    [SpecialistIsInFollowNews] NVARCHAR(MAX) NULL,
    [SpecialistHowknewAboutUs] NVARCHAR(MAX) NULL,
    [TraineeIsInFollowNews] NVARCHAR(MAX) NULL,
    [TraineeHowknewAboutUs] NVARCHAR(MAX) NULL,
    [RoleId] CHAR(36) NULL,
    CONSTRAINT [PK_ContactInfo] PRIMARY KEY ([ContactId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'CourseMaterials')
)
BEGIN
CREATE TABLE [CourseMaterials] (
    [MaterialId] CHAR(36) NOT NULL,
    [Name] NVARCHAR(MAX) NULL,
    [CourseId] CHAR(36) NOT NULL,
    [ImageId] CHAR(36) NOT NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_CourseMaterials] PRIMARY KEY ([MaterialId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'CourseRegistrations')
)
BEGIN
CREATE TABLE [CourseRegistrations] (
    [CourseRegistrationId] CHAR(36) NOT NULL,
    [CourseId] CHAR(36) NOT NULL,
    [AccountId] CHAR(36) NOT NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NOT NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_CourseRegistrations] PRIMARY KEY ([CourseRegistrationId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Courses')
)
BEGIN
CREATE TABLE [Courses] (
    [CourseId] CHAR(36) NOT NULL,
    [CourseTitleAR] NVARCHAR(MAX) NULL,
    [CourseTitleEN] NVARCHAR(MAX) NULL,
    [CourseDescriptionAR] NVARCHAR(MAX) NULL,
    [CourseDescriptionEN] NVARCHAR(MAX) NULL,
    [StartDate] DATE NULL,
    [EndDate] DATE NULL,
    [Duration] NVARCHAR(MAX) NULL,
    [Instructors] NVARCHAR(MAX) NULL,
    [ImageId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Courses] PRIMARY KEY ([CourseId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Donations')
)
BEGIN
CREATE TABLE [Donations] (
    [DonationId] CHAR(36) NOT NULL,
    [DonarFirstName] NVARCHAR(MAX) NOT NULL,
    [DonarMiddleName] NVARCHAR(MAX) NULL,
    [DonarLastName] NVARCHAR(MAX) NOT NULL,
    [DonationAmount] NVARCHAR(MAX) NULL,
    [DonationInterval] NVARCHAR(MAX) NULL,
    [ContactId] CHAR(36) NOT NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_Donations] PRIMARY KEY ([DonationId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'EventAttendees')
)
BEGIN
CREATE TABLE [EventAttendees] (
    [EventAttendeeId] CHAR(36) NOT NULL,
    [EventId] CHAR(36) NOT NULL,
    [FirstName] NVARCHAR(MAX) NOT NULL,
    [MiddleName] NVARCHAR(MAX) NULL,
    [LastName] NVARCHAR(MAX) NOT NULL,
    [ContactId] CHAR(36) NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_EventAttendees] PRIMARY KEY ([EventAttendeeId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Events')
)
BEGIN
CREATE TABLE [Events] (
    [EventId] CHAR(36) NOT NULL,
    [EventTitleAR] NVARCHAR(MAX) NULL,
    [EventTitleEN] NVARCHAR(MAX) NULL,
    [EventDescriptionAR] NVARCHAR(MAX) NULL,
    [EventDescriptionEN] NVARCHAR(MAX) NULL,
    [EventStartDate] DATETIME2(3) NOT NULL,
    [EventStartTime] NVARCHAR(MAX) NULL,
    [EventEndDate] DATETIME2(3) NULL,
    [EventEndTime] NVARCHAR(MAX) NULL,
    [IsFeatured] BIT NULL,
    [ImageId] CHAR(36) NULL,
    [ContactId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Events] PRIMARY KEY ([EventId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Faqs')
)
BEGIN
CREATE TABLE [Faqs] (
    [FaqId] CHAR(36) NOT NULL,
    [FaqTitleAR] NVARCHAR(MAX) NULL,
    [FaqQuestionAR] NVARCHAR(MAX) NULL,
    [FaqAnswerAR] NVARCHAR(MAX) NULL,
    [FaqTitleEN] NVARCHAR(MAX) NULL,
    [FaqQuestionEN] NVARCHAR(MAX) NULL,
    [FaqAnswerEN] NVARCHAR(MAX) NULL,
    [Counter] DECIMAL(18,0) NULL,
    [SpecialistId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Faqs] PRIMARY KEY ([FaqId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Galleries')
)
BEGIN
CREATE TABLE [Galleries] (
    [GalleryId] CHAR(36) NOT NULL,
    [GalleryTitle] NVARCHAR(MAX) NULL,
    [GalleryDescription] NVARCHAR(MAX) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NOT NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Galleries] PRIMARY KEY ([GalleryId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Images')
)
BEGIN
CREATE TABLE [Images] (
    [ImageId] CHAR(36) NOT NULL,
    [ImageTitle] NVARCHAR(MAX) NULL,
    [ImageData] VARBINARY(MAX) NOT NULL,
    [ImageType] NVARCHAR(MAX) NOT NULL,
    [ImagePath] NVARCHAR(MAX) NULL,
    [CourseId] CHAR(36) NULL,
    [GalleryId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Images] PRIMARY KEY ([ImageId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Members')
)
BEGIN
CREATE TABLE [Members] (
    [AccountId] CHAR(36) NOT NULL,
    [FirstName] NVARCHAR(MAX) NOT NULL,
    [MiddleName] NVARCHAR(MAX) NULL,
    [LastName] NVARCHAR(MAX) NULL,
    [BirthDate] DATE NULL,
    [ContactId] CHAR(36) NULL,
    [ImageId] CHAR(36) NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [UserName] NVARCHAR(MAX) NULL,
    [Password] NVARCHAR(MAX) NULL,
    [MembershipTypeId] CHAR(36) NULL,
    CONSTRAINT [PK_Members] PRIMARY KEY ([AccountId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'MembershipTypes')
)
BEGIN
CREATE TABLE [MembershipTypes] (
    [MembershipTypeId] CHAR(36) NOT NULL,
    [MembershipTypeName] NVARCHAR(MAX) NOT NULL,
    [StatusCode] BIT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_MembershipTypes] PRIMARY KEY ([MembershipTypeId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Memberssss')
)
BEGIN
CREATE TABLE [Memberssss] (
    [MemberID] INT IDENTITY(1,1) NOT NULL,
    [MemberFirstName] NVARCHAR(100) NOT NULL,
    [MemberLastName] NVARCHAR(100) NOT NULL,
    [MemberPhoneNum] NVARCHAR(20) NOT NULL,
    [MemberWhatsappNum] NVARCHAR(20) NULL,
    [MemberEmail] NVARCHAR(191) NOT NULL,
    [MemberInsertedPassword] NVARCHAR(200) NOT NULL,
    [MembershipType] NVARCHAR(50) NOT NULL,
    [ChildFirstName] NVARCHAR(100) NULL,
    [ChildLastName] NVARCHAR(100) NULL,
    [ChildGender] NVARCHAR(10) NULL,
    [ChildDisabilityType] NVARCHAR(200) NULL,
    [ParentFullName] NVARCHAR(200) NULL,
    [ParentQualifications] NVARCHAR(200) NULL,
    [ParentOccupation] NVARCHAR(200) NULL,
    [ParentRelationWithChild] NVARCHAR(200) NULL,
    [ParentNumberOfFamilyMembers] INT NULL,
    [ParentSocialCondition] NVARCHAR(20) NULL,
    [ParentIsHavingOtherFamilyDisabilities] BIT NULL,
    [ParentRelationWithOtherFamitlyDisabilities] NVARCHAR(MAX) NULL,
    [ParentHowknewAboutUs] NVARCHAR(MAX) NULL,
    [ParentSupportQuestions] NVARCHAR(MAX) NULL,
    [ParentSubjectSuggestions] NVARCHAR(MAX) NULL,
    [SpecialistFullName] NVARCHAR(200) NULL,
    [SpecialistGovernorate] NVARCHAR(100) NULL,
    [SpecialistWorkField] NVARCHAR(200) NULL,
    [SpecialistQualifications] NVARCHAR(200) NULL,
    [SpecialistOccupation] NVARCHAR(200) NULL,
    [SpecialistIsInFollowNews] BIT NULL,
    [SpecialistHowknewAboutUs] NVARCHAR(MAX) NULL,
    [TraineeFullName] NVARCHAR(200) NULL,
    [TraineeGovernorate] NVARCHAR(100) NULL,
    [TraineeWorkField] NVARCHAR(200) NULL,
    [TraineeQualifications] NVARCHAR(200) NULL,
    [TraineeOccupation] NVARCHAR(200) NULL,
    [TraineeIsInFollowNews] BIT NULL,
    [TraineeHowknewAboutUs] NVARCHAR(MAX) NULL,
    [CreatedAt] DATETIME2(3) NULL,
    CONSTRAINT [PK_Memberssss] PRIMARY KEY ([MemberID])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Membersssss')
)
BEGIN
CREATE TABLE [Membersssss] (
    [AccountId] CHAR(36) NOT NULL,
    [FirstName] NVARCHAR(MAX) NOT NULL,
    [MiddleName] NVARCHAR(MAX) NULL,
    [LastName] NVARCHAR(MAX) NOT NULL,
    [BirthDate] DATE NULL,
    [ContactId] CHAR(36) NULL,
    [ImageId] CHAR(36) NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NOT NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Membersssss] PRIMARY KEY ([AccountId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Parents')
)
BEGIN
CREATE TABLE [Parents] (
    [AccountId] CHAR(36) NOT NULL,
    [RelationToChild] NVARCHAR(MAX) NOT NULL,
    [EducationDegree] NVARCHAR(MAX) NOT NULL,
    [Occupation] NVARCHAR(MAX) NOT NULL,
    [IsInReceiveNewsEmail] BIT NULL,
    [FamilyMembersNumber] NVARCHAR(MAX) NOT NULL,
    [SocialCondition] NVARCHAR(MAX) NOT NULL,
    [IsHasFamilyCases] BIT NOT NULL,
    [RelationWithFamilyCase] NVARCHAR(MAX) NULL,
    [SupportAndConsultationDesc] NVARCHAR(MAX) NULL,
    [TopicSuggestions] NVARCHAR(MAX) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    CONSTRAINT [PK_Parents] PRIMARY KEY ([AccountId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramContentProgress')
)
BEGIN
CREATE TABLE [ProgramContentProgress] (
    [ProgramContentProgressId] CHAR(36) NOT NULL,
    [ProgramEnrollmentId] CHAR(36) NOT NULL,
    [ProgramStepContentId] CHAR(36) NOT NULL,
    [ProgressState] NVARCHAR(50) NOT NULL,
    [PositionSeconds] INT NOT NULL CONSTRAINT [DF_ProgramContentProgress_PositionSeconds] DEFAULT (0),
    [StartedOn] DATETIME2(0) NULL,
    [CompletedOn] DATETIME2(0) NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramContentProgress] PRIMARY KEY ([ProgramContentProgressId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramEnrollments')
)
BEGIN
CREATE TABLE [ProgramEnrollments] (
    [ProgramEnrollmentId] CHAR(36) NOT NULL,
    [ProgramId] CHAR(36) NOT NULL,
    [AccountId] CHAR(36) NOT NULL,
    [ChildId] CHAR(36) NULL,
    [EnrollmentState] NVARCHAR(50) NOT NULL,
    [StartedOn] DATETIME2(0) NULL,
    [CompletedOn] DATETIME2(0) NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramEnrollments] PRIMARY KEY ([ProgramEnrollmentId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramMedia')
)
BEGIN
CREATE TABLE [ProgramMedia] (
    [ProgramMediaId] CHAR(36) NOT NULL,
    [ProgramId] CHAR(36) NOT NULL,
    [MediaType] NVARCHAR(50) NOT NULL,
    [Disk] NVARCHAR(100) NOT NULL,
    [FilePath] NVARCHAR(191) NOT NULL,
    [OriginalName] NVARCHAR(191) NULL,
    [MimeType] NVARCHAR(100) NULL,
    [FileSize] BIGINT NULL,
    [TitleAR] NVARCHAR(191) NULL,
    [TitleEN] NVARCHAR(191) NULL,
    [AltTextAR] NVARCHAR(MAX) NULL,
    [AltTextEN] NVARCHAR(MAX) NULL,
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramMedia_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramMedia] PRIMARY KEY ([ProgramMediaId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramParts')
)
BEGIN
CREATE TABLE [ProgramParts] (
    [ProgramPartId] CHAR(36) NOT NULL,
    [ProgramId] CHAR(36) NOT NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [TitleAR] NVARCHAR(191) NOT NULL,
    [TitleEN] NVARCHAR(191) NOT NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramParts_SortOrder] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramParts_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramParts] PRIMARY KEY ([ProgramPartId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramQuestionOptions')
)
BEGIN
CREATE TABLE [ProgramQuestionOptions] (
    [ProgramQuestionOptionId] CHAR(36) NOT NULL,
    [ProgramQuestionId] CHAR(36) NOT NULL,
    [Value] NVARCHAR(191) NOT NULL,
    [LabelAR] NVARCHAR(MAX) NOT NULL,
    [LabelEN] NVARCHAR(MAX) NOT NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramQuestionOptions_SortOrder] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramQuestionOptions_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramQuestionOptions] PRIMARY KEY ([ProgramQuestionOptionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramQuestionnaires')
)
BEGIN
CREATE TABLE [ProgramQuestionnaires] (
    [ProgramQuestionnaireId] CHAR(36) NOT NULL,
    [ProgramStepId] CHAR(36) NOT NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [TitleAR] NVARCHAR(191) NOT NULL,
    [TitleEN] NVARCHAR(191) NOT NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [Version] INT NOT NULL CONSTRAINT [DF_ProgramQuestionnaires_Version] DEFAULT (1),
    [AllowMultipleSubmissions] BIT NOT NULL CONSTRAINT [DF_ProgramQuestionnaires_AllowMultipleSubmissions] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramQuestionnaires_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramQuestionnaires] PRIMARY KEY ([ProgramQuestionnaireId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramQuestions')
)
BEGIN
CREATE TABLE [ProgramQuestions] (
    [ProgramQuestionId] CHAR(36) NOT NULL,
    [ProgramQuestionnaireId] CHAR(36) NOT NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [QuestionType] NVARCHAR(50) NOT NULL,
    [PromptAR] NVARCHAR(MAX) NOT NULL,
    [PromptEN] NVARCHAR(MAX) NOT NULL,
    [HelpTextAR] NVARCHAR(MAX) NULL,
    [HelpTextEN] NVARCHAR(MAX) NULL,
    [IsRequired] BIT NOT NULL CONSTRAINT [DF_ProgramQuestions_IsRequired] DEFAULT (0),
    [AllowsMultipleOptions] BIT NOT NULL CONSTRAINT [DF_ProgramQuestions_AllowsMultipleOptions] DEFAULT (0),
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramQuestions_SortOrder] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramQuestions_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramQuestions] PRIMARY KEY ([ProgramQuestionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramResponseOptions')
)
BEGIN
CREATE TABLE [ProgramResponseOptions] (
    [ProgramResponseOptionId] CHAR(36) NOT NULL,
    [ProgramResponseId] CHAR(36) NOT NULL,
    [ProgramQuestionOptionId] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramResponseOptions] PRIMARY KEY ([ProgramResponseOptionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramResponses')
)
BEGIN
CREATE TABLE [ProgramResponses] (
    [ProgramResponseId] CHAR(36) NOT NULL,
    [ProgramSubmissionId] CHAR(36) NOT NULL,
    [ProgramQuestionId] CHAR(36) NOT NULL,
    [ResponseType] NVARCHAR(50) NOT NULL,
    [TextValue] NVARCHAR(MAX) NULL,
    [IntegerValue] INT NULL,
    [BooleanValue] BIT NULL,
    [DateTimeValue] DATETIME2(0) NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramResponses] PRIMARY KEY ([ProgramResponseId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramSections')
)
BEGIN
CREATE TABLE [ProgramSections] (
    [ProgramSectionId] CHAR(36) NOT NULL,
    [ProgramPartId] CHAR(36) NOT NULL,
    [ParentSectionId] CHAR(36) NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [TitleAR] NVARCHAR(191) NOT NULL,
    [TitleEN] NVARCHAR(191) NOT NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramSections_SortOrder] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramSections_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramSections] PRIMARY KEY ([ProgramSectionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramStepContents')
)
BEGIN
CREATE TABLE [ProgramStepContents] (
    [ProgramStepContentId] CHAR(36) NOT NULL,
    [ProgramStepId] CHAR(36) NOT NULL,
    [ParentContentId] CHAR(36) NULL,
    [ProgramMediaId] CHAR(36) NULL,
    [ThumbnailMediaId] CHAR(36) NULL,
    [ContentType] NVARCHAR(50) NOT NULL,
    [TitleAR] NVARCHAR(191) NULL,
    [TitleEN] NVARCHAR(191) NULL,
    [BodyAR] NVARCHAR(MAX) NULL,
    [BodyEN] NVARCHAR(MAX) NULL,
    [ExternalUrl] NVARCHAR(191) NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramStepContents_SortOrder] DEFAULT (0),
    [IsRequired] BIT NOT NULL CONSTRAINT [DF_ProgramStepContents_IsRequired] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramStepContents_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramStepContents] PRIMARY KEY ([ProgramStepContentId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramSteps')
)
BEGIN
CREATE TABLE [ProgramSteps] (
    [ProgramStepId] CHAR(36) NOT NULL,
    [ProgramSectionId] CHAR(36) NOT NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [StepType] NVARCHAR(50) NOT NULL,
    [TitleAR] NVARCHAR(191) NOT NULL,
    [TitleEN] NVARCHAR(191) NOT NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramSteps_SortOrder] DEFAULT (0),
    [IsRequired] BIT NOT NULL CONSTRAINT [DF_ProgramSteps_IsRequired] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramSteps_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramSteps] PRIMARY KEY ([ProgramStepId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramSubmissions')
)
BEGIN
CREATE TABLE [ProgramSubmissions] (
    [ProgramSubmissionId] CHAR(36) NOT NULL,
    [ProgramQuestionnaireId] CHAR(36) NOT NULL,
    [AccountId] CHAR(36) NOT NULL,
    [ChildId] CHAR(36) NULL,
    [QuestionnaireVersion] INT NOT NULL,
    [SubmissionState] NVARCHAR(50) NOT NULL,
    [SubmittedOn] DATETIME2(0) NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramSubmissions] PRIMARY KEY ([ProgramSubmissionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramTranscriptCues')
)
BEGIN
CREATE TABLE [ProgramTranscriptCues] (
    [ProgramTranscriptCueId] CHAR(36) NOT NULL,
    [ProgramStepContentId] CHAR(36) NOT NULL,
    [StartMilliseconds] INT NOT NULL,
    [EndMilliseconds] INT NULL,
    [TextAR] NVARCHAR(MAX) NULL,
    [TextEN] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL CONSTRAINT [DF_ProgramTranscriptCues_SortOrder] DEFAULT (0),
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_ProgramTranscriptCues_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramTranscriptCues] PRIMARY KEY ([ProgramTranscriptCueId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ProgramUserProgress')
)
BEGIN
CREATE TABLE [ProgramUserProgress] (
    [ProgramUserProgressId] CHAR(36) NOT NULL,
    [ProgramEnrollmentId] CHAR(36) NOT NULL,
    [CurrentStepId] CHAR(36) NULL,
    [CompletedStepCount] INT NOT NULL CONSTRAINT [DF_ProgramUserProgress_CompletedStepCount] DEFAULT (0),
    [ProgressPercent] INT NOT NULL CONSTRAINT [DF_ProgramUserProgress_ProgressPercent] DEFAULT (0),
    [LastAccessedOn] DATETIME2(0) NULL,
    [CompletedOn] DATETIME2(0) NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_ProgramUserProgress] PRIMARY KEY ([ProgramUserProgressId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Programs')
)
BEGIN
CREATE TABLE [Programs] (
    [ProgramId] CHAR(36) NOT NULL,
    [Code] NVARCHAR(100) NOT NULL,
    [Slug] NVARCHAR(191) NOT NULL,
    [TitleAR] NVARCHAR(191) NOT NULL,
    [TitleEN] NVARCHAR(191) NOT NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [PublishState] NVARCHAR(50) NOT NULL,
    [Version] INT NOT NULL CONSTRAINT [DF_Programs_Version] DEFAULT (1),
    [PublishedOn] DATETIME2(0) NULL,
    [StatusCode] BIT NOT NULL CONSTRAINT [DF_Programs_StatusCode] DEFAULT (1),
    [CreatedBy] BIGINT NULL,
    [CreatedOn] DATETIME2(0) NOT NULL,
    [ModifiedBy] BIGINT NULL,
    [ModifiedOn] DATETIME2(0) NOT NULL,
    CONSTRAINT [PK_Programs] PRIMARY KEY ([ProgramId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'RequestStatuses')
)
BEGIN
CREATE TABLE [RequestStatuses] (
    [RequestStatusId] CHAR(36) NOT NULL,
    [RequestStatusName] NVARCHAR(MAX) NULL,
    [StatusCode] BIT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_RequestStatuses] PRIMARY KEY ([RequestStatusId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ResetPasswords')
)
BEGIN
CREATE TABLE [ResetPasswords] (
    [UserId] CHAR(36) NOT NULL,
    [Email] NVARCHAR(MAX) NULL,
    [ResetCode] CHAR(36) NULL,
    [StatusCode] BIT NULL,
    [ModifiedOn] DATETIME2(3) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_ResetPasswords] PRIMARY KEY ([UserId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Services')
)
BEGIN
CREATE TABLE [Services] (
    [ServiceId] CHAR(36) NOT NULL,
    [ServiceNameAR] NVARCHAR(MAX) NULL,
    [ServiceNameEN] NVARCHAR(MAX) NULL,
    [ServiceDescriptionAR] NVARCHAR(MAX) NULL,
    [ServiceDescriptionEN] NVARCHAR(MAX) NULL,
    [ServiceType] NVARCHAR(MAX) NULL,
    [ImageId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Services] PRIMARY KEY ([ServiceId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Sessions')
)
BEGIN
CREATE TABLE [Sessions] (
    [SessionId] CHAR(36) NOT NULL,
    [Date] DATE NOT NULL,
    [StartTime] NVARCHAR(MAX) NOT NULL,
    [EndTime] NVARCHAR(MAX) NULL,
    [Duration] NVARCHAR(MAX) NULL,
    [ParentPhone] NVARCHAR(MAX) NULL,
    [ParentToAdminNote] NVARCHAR(MAX) NULL,
    [RequestStatusId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Sessions] PRIMARY KEY ([SessionId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Specialists')
)
BEGIN
CREATE TABLE [Specialists] (
    [AccountId] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_Specialists] PRIMARY KEY ([AccountId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Stories')
)
BEGIN
CREATE TABLE [Stories] (
    [StoryId] CHAR(36) NOT NULL,
    [TitleEN] NVARCHAR(MAX) NULL,
    [DescriptionEN] NVARCHAR(MAX) NULL,
    [TitleAR] NVARCHAR(MAX) NULL,
    [DescriptionAR] NVARCHAR(MAX) NULL,
    [MediaType] NVARCHAR(50) NULL,
    [Url] NVARCHAR(MAX) NULL,
    [ImageId] CHAR(36) NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [StatusCode] BIT NOT NULL,
    CONSTRAINT [PK_Stories] PRIMARY KEY ([StoryId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Trainees')
)
BEGIN
CREATE TABLE [Trainees] (
    [AccountId] CHAR(36) NOT NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    CONSTRAINT [PK_Trainees] PRIMARY KEY ([AccountId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Videos')
)
BEGIN
CREATE TABLE [Videos] (
    [videoId] CHAR(36) NOT NULL,
    [VideoTitleAR] NVARCHAR(MAX) NULL,
    [VideoTitleEN] NVARCHAR(MAX) NULL,
    [VideoDescriptionAR] NVARCHAR(MAX) NULL,
    [VideoDescriptionEN] NVARCHAR(MAX) NULL,
    [VideoUrl] NVARCHAR(MAX) NOT NULL,
    [GalleryId] CHAR(36) NULL,
    [StatusCode] BIT NOT NULL,
    [CreatedBy] CHAR(36) NULL,
    [CreatedOn] DATETIME2(3) NOT NULL,
    [ModifiedBy] CHAR(36) NULL,
    [ModifiedOn] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_Videos] PRIMARY KEY ([videoId])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'admin_audit_events')
)
BEGIN
CREATE TABLE [admin_audit_events] (
    [id] BIGINT IDENTITY(1,1) NOT NULL,
    [laravel_user_id] BIGINT NULL,
    [action] NVARCHAR(100) NOT NULL,
    [subject_type] NVARCHAR(100) NOT NULL,
    [subject_key] NVARCHAR(36) NOT NULL,
    [old_status] NVARCHAR(100) NULL,
    [new_status] NVARCHAR(100) NULL,
    [metadata] NVARCHAR(MAX) NULL,
    [created_at] DATETIME2(0) NOT NULL CONSTRAINT [DF_admin_audit_events_created_at] DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT [PK_admin_audit_events] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'cache')
)
BEGIN
CREATE TABLE [cache] (
    [key] NVARCHAR(191) NOT NULL,
    [value] NVARCHAR(MAX) NOT NULL,
    [expiration] INT NOT NULL,
    CONSTRAINT [PK_cache] PRIMARY KEY ([key])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'cache_locks')
)
BEGIN
CREATE TABLE [cache_locks] (
    [key] NVARCHAR(191) NOT NULL,
    [owner] NVARCHAR(255) NOT NULL,
    [expiration] INT NOT NULL,
    CONSTRAINT [PK_cache_locks] PRIMARY KEY ([key])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'failed_jobs')
)
BEGIN
CREATE TABLE [failed_jobs] (
    [id] BIGINT IDENTITY(1,1) NOT NULL,
    [uuid] NVARCHAR(191) NOT NULL,
    [connection] NVARCHAR(MAX) NOT NULL,
    [queue] NVARCHAR(MAX) NOT NULL,
    [payload] NVARCHAR(MAX) NOT NULL,
    [exception] NVARCHAR(MAX) NOT NULL,
    [failed_at] DATETIME2(3) NOT NULL,
    CONSTRAINT [PK_failed_jobs] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'job_batches')
)
BEGIN
CREATE TABLE [job_batches] (
    [id] NVARCHAR(191) NOT NULL,
    [name] NVARCHAR(255) NOT NULL,
    [total_jobs] INT NOT NULL,
    [pending_jobs] INT NOT NULL,
    [failed_jobs] INT NOT NULL,
    [failed_job_ids] NVARCHAR(MAX) NOT NULL,
    [options] NVARCHAR(MAX) NULL,
    [cancelled_at] INT NULL,
    [created_at] INT NOT NULL,
    [finished_at] INT NULL,
    CONSTRAINT [PK_job_batches] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'jobs')
)
BEGIN
CREATE TABLE [jobs] (
    [id] BIGINT IDENTITY(1,1) NOT NULL,
    [queue] NVARCHAR(191) NOT NULL,
    [payload] NVARCHAR(MAX) NOT NULL,
    [attempts] TINYINT NOT NULL,
    [reserved_at] INT NULL,
    [available_at] INT NOT NULL,
    [created_at] INT NOT NULL,
    CONSTRAINT [PK_jobs] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'laravel_sessions')
)
BEGIN
CREATE TABLE [laravel_sessions] (
    [id] NVARCHAR(191) NOT NULL,
    [user_id] BIGINT NULL,
    [ip_address] NVARCHAR(45) NULL,
    [user_agent] NVARCHAR(MAX) NULL,
    [payload] NVARCHAR(MAX) NOT NULL,
    [last_activity] INT NOT NULL,
    CONSTRAINT [PK_laravel_sessions] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'laravel_users')
)
BEGIN
CREATE TABLE [laravel_users] (
    [id] BIGINT IDENTITY(1,1) NOT NULL,
    [name] NVARCHAR(255) NOT NULL,
    [username] NVARCHAR(255) NULL,
    [email] NVARCHAR(191) NOT NULL,
    [email_verified_at] DATETIME2(3) NULL,
    [password] NVARCHAR(255) NOT NULL,
    [role] NVARCHAR(30) NOT NULL CONSTRAINT [DF_laravel_users_role] DEFAULT (N'admin'),
    [is_active] BIT NOT NULL CONSTRAINT [DF_laravel_users_is_active] DEFAULT (1),
    [admin_locale] NVARCHAR(5) NOT NULL CONSTRAINT [DF_laravel_users_admin_locale] DEFAULT (N'en'),
    [remember_token] NVARCHAR(100) NULL,
    [created_at] DATETIME2(3) NULL,
    [updated_at] DATETIME2(3) NULL,
    CONSTRAINT [PK_laravel_users] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'migrations')
)
BEGIN
CREATE TABLE [migrations] (
    [id] INT IDENTITY(1,1) NOT NULL,
    [migration] NVARCHAR(255) NOT NULL,
    [batch] INT NOT NULL,
    CONSTRAINT [PK_migrations] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'password_reset_tokens')
)
BEGIN
CREATE TABLE [password_reset_tokens] (
    [email] NVARCHAR(191) NOT NULL,
    [token] NVARCHAR(255) NOT NULL,
    [created_at] DATETIME2(3) NULL,
    CONSTRAINT [PK_password_reset_tokens] PRIMARY KEY ([email])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'personal_access_tokens')
)
BEGIN
CREATE TABLE [personal_access_tokens] (
    [id] BIGINT IDENTITY(1,1) NOT NULL,
    [tokenable_type] NVARCHAR(191) NOT NULL,
    [tokenable_id] BIGINT NOT NULL,
    [name] NVARCHAR(MAX) NOT NULL,
    [token] NVARCHAR(64) NOT NULL,
    [abilities] NVARCHAR(MAX) NULL,
    [last_used_at] DATETIME2(3) NULL,
    [expires_at] DATETIME2(3) NULL,
    [created_at] DATETIME2(3) NULL,
    [updated_at] DATETIME2(3) NULL,
    CONSTRAINT [PK_personal_access_tokens] PRIMARY KEY ([id])
);
END
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'sysdiagrams')
)
BEGIN
CREATE TABLE [sysdiagrams] (
    [name] NVARCHAR(128) NOT NULL,
    [principal_id] INT NOT NULL,
    [diagram_id] INT IDENTITY(1,1) NOT NULL,
    [version] INT NULL,
    [definition] VARBINARY(MAX) NULL,
    CONSTRAINT [PK_sysdiagrams] PRIMARY KEY ([diagram_id])
);
END
GO


-- Add columns that existing tables may not have yet. Existing columns and rows stay as they are.
IF EXISTS (SELECT 1 FROM sys.tables t INNER JOIN sys.schemas s ON s.schema_id = t.schema_id WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users'))
AND NOT EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.tables t ON t.object_id = c.object_id
    INNER JOIN sys.schemas s ON s.schema_id = t.schema_id
    WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users') AND LOWER(c.name) = LOWER(N'username')
)
BEGIN TRY
    ALTER TABLE [laravel_users] ADD [username] NVARCHAR(255) NULL;
END TRY
BEGIN CATCH
END CATCH
GO
IF EXISTS (SELECT 1 FROM sys.tables t INNER JOIN sys.schemas s ON s.schema_id = t.schema_id WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users'))
AND NOT EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.tables t ON t.object_id = c.object_id
    INNER JOIN sys.schemas s ON s.schema_id = t.schema_id
    WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users') AND LOWER(c.name) = LOWER(N'role')
)
BEGIN TRY
    ALTER TABLE [laravel_users] ADD [role] NVARCHAR(30) NOT NULL CONSTRAINT [DF_laravel_users_role] DEFAULT (N'admin');
END TRY
BEGIN CATCH
END CATCH
GO
IF EXISTS (SELECT 1 FROM sys.tables t INNER JOIN sys.schemas s ON s.schema_id = t.schema_id WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users'))
AND NOT EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.tables t ON t.object_id = c.object_id
    INNER JOIN sys.schemas s ON s.schema_id = t.schema_id
    WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users') AND LOWER(c.name) = LOWER(N'is_active')
)
BEGIN TRY
    ALTER TABLE [laravel_users] ADD [is_active] BIT NOT NULL CONSTRAINT [DF_laravel_users_is_active] DEFAULT (1);
END TRY
BEGIN CATCH
END CATCH
GO
IF EXISTS (SELECT 1 FROM sys.tables t INNER JOIN sys.schemas s ON s.schema_id = t.schema_id WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users'))
AND NOT EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.tables t ON t.object_id = c.object_id
    INNER JOIN sys.schemas s ON s.schema_id = t.schema_id
    WHERE s.name = N'dbo' AND LOWER(t.name) = LOWER(N'laravel_users') AND LOWER(c.name) = LOWER(N'admin_locale')
)
BEGIN TRY
    ALTER TABLE [laravel_users] ADD [admin_locale] NVARCHAR(5) NOT NULL CONSTRAINT [DF_laravel_users_admin_locale] DEFAULT (N'en');
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Articles_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Articles')
)
IF COL_LENGTH(N'dbo.Articles', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Articles_AspNetUsers] ON [Articles] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Articles_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Articles')
)
IF COL_LENGTH(N'dbo.Articles', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Articles_AspNetUsers1] ON [Articles] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Articles_Images') AND object_id = OBJECT_ID(N'dbo.Articles')
)
IF COL_LENGTH(N'dbo.Articles', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Articles_Images] ON [Articles] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetRoleClaims', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_AspNetRoleClaims_AspNetRoles') AND object_id = OBJECT_ID(N'dbo.AspNetRoleClaims')
)
IF COL_LENGTH(N'dbo.AspNetRoleClaims', N'RoleId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_AspNetRoleClaims_AspNetRoles] ON [AspNetRoleClaims] ([RoleId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserClaims', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_AspNetUserClaims_AspNetUsers_UserId') AND object_id = OBJECT_ID(N'dbo.AspNetUserClaims')
)
IF COL_LENGTH(N'dbo.AspNetUserClaims', N'UserId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_AspNetUserClaims_AspNetUsers_UserId] ON [AspNetUserClaims] ([UserId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserLogins', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_AspNetUserLogins_AspNetUsers_UserId') AND object_id = OBJECT_ID(N'dbo.AspNetUserLogins')
)
IF COL_LENGTH(N'dbo.AspNetUserLogins', N'UserId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_AspNetUserLogins_AspNetUsers_UserId] ON [AspNetUserLogins] ([UserId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserRoles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_AspNetUserRoles_AspNetRoles_RoleId') AND object_id = OBJECT_ID(N'dbo.AspNetUserRoles')
)
IF COL_LENGTH(N'dbo.AspNetUserRoles', N'RoleId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_AspNetUserRoles_AspNetRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Children_Files') AND object_id = OBJECT_ID(N'dbo.Children')
)
IF COL_LENGTH(N'dbo.Children', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Children_Files] ON [Children] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Children_Parents') AND object_id = OBJECT_ID(N'dbo.Children')
)
IF COL_LENGTH(N'dbo.Children', N'ParentId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Children_Parents] ON [Children] ([ParentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Children_RequestStatuses') AND object_id = OBJECT_ID(N'dbo.Children')
)
IF COL_LENGTH(N'dbo.Children', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Children_RequestStatuses] ON [Children] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Consultations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Consultations_RequestStatuses') AND object_id = OBJECT_ID(N'dbo.Consultations')
)
IF COL_LENGTH(N'dbo.Consultations', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Consultations_RequestStatuses] ON [Consultations] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseMaterials', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_CourseMaterials_Courses') AND object_id = OBJECT_ID(N'dbo.CourseMaterials')
)
IF COL_LENGTH(N'dbo.CourseMaterials', N'CourseId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_CourseMaterials_Courses] ON [CourseMaterials] ([CourseId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseMaterials', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_CourseMaterials_Images') AND object_id = OBJECT_ID(N'dbo.CourseMaterials')
)
IF COL_LENGTH(N'dbo.CourseMaterials', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_CourseMaterials_Images] ON [CourseMaterials] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseRegistrations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_CourseRegistrations_Courses') AND object_id = OBJECT_ID(N'dbo.CourseRegistrations')
)
IF COL_LENGTH(N'dbo.CourseRegistrations', N'CourseId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_CourseRegistrations_Courses] ON [CourseRegistrations] ([CourseId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseRegistrations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_CourseRegistrations_Trainees') AND object_id = OBJECT_ID(N'dbo.CourseRegistrations')
)
IF COL_LENGTH(N'dbo.CourseRegistrations', N'AccountId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_CourseRegistrations_Trainees] ON [CourseRegistrations] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Courses_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Courses')
)
IF COL_LENGTH(N'dbo.Courses', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Courses_AspNetUsers] ON [Courses] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Courses_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Courses')
)
IF COL_LENGTH(N'dbo.Courses', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Courses_AspNetUsers1] ON [Courses] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Courses_Images') AND object_id = OBJECT_ID(N'dbo.Courses')
)
IF COL_LENGTH(N'dbo.Courses', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Courses_Images] ON [Courses] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Donations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Donations_Addresses1') AND object_id = OBJECT_ID(N'dbo.Donations')
)
IF COL_LENGTH(N'dbo.Donations', N'ContactId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Donations_Addresses1] ON [Donations] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Donations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Donations_RequestStatuses') AND object_id = OBJECT_ID(N'dbo.Donations')
)
IF COL_LENGTH(N'dbo.Donations', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Donations_RequestStatuses] ON [Donations] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_EventAttendances_Events') AND object_id = OBJECT_ID(N'dbo.EventAttendees')
)
IF COL_LENGTH(N'dbo.EventAttendees', N'EventId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_EventAttendances_Events] ON [EventAttendees] ([EventId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_EventAttendees_ContactInfo') AND object_id = OBJECT_ID(N'dbo.EventAttendees')
)
IF COL_LENGTH(N'dbo.EventAttendees', N'ContactId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_EventAttendees_ContactInfo] ON [EventAttendees] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_EventAttendees_RequestStatuses') AND object_id = OBJECT_ID(N'dbo.EventAttendees')
)
IF COL_LENGTH(N'dbo.EventAttendees', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_EventAttendees_RequestStatuses] ON [EventAttendees] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Events_Addresses') AND object_id = OBJECT_ID(N'dbo.Events')
)
IF COL_LENGTH(N'dbo.Events', N'ContactId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Events_Addresses] ON [Events] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Events_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Events')
)
IF COL_LENGTH(N'dbo.Events', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Events_AspNetUsers] ON [Events] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Events_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Events')
)
IF COL_LENGTH(N'dbo.Events', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Events_AspNetUsers1] ON [Events] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Events_Images') AND object_id = OBJECT_ID(N'dbo.Events')
)
IF COL_LENGTH(N'dbo.Events', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Events_Images] ON [Events] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_FAQ s_Consultations') AND object_id = OBJECT_ID(N'dbo.Faqs')
)
IF COL_LENGTH(N'dbo.Faqs', N'SpecialistId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_FAQ s_Consultations] ON [Faqs] ([SpecialistId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_FAQs_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Faqs')
)
IF COL_LENGTH(N'dbo.Faqs', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_FAQs_AspNetUsers] ON [Faqs] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_FAQs_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Faqs')
)
IF COL_LENGTH(N'dbo.Faqs', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_FAQs_AspNetUsers1] ON [Faqs] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Galleries_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Galleries')
)
IF COL_LENGTH(N'dbo.Galleries', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Galleries_AspNetUsers] ON [Galleries] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Galleries_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Galleries')
)
IF COL_LENGTH(N'dbo.Galleries', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Galleries_AspNetUsers1] ON [Galleries] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Images_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Images')
)
IF COL_LENGTH(N'dbo.Images', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Images_AspNetUsers] ON [Images] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Images_Galleries') AND object_id = OBJECT_ID(N'dbo.Images')
)
IF COL_LENGTH(N'dbo.Images', N'GalleryId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Images_Galleries] ON [Images] ([GalleryId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Members_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Members')
)
IF COL_LENGTH(N'dbo.Members', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Members_AspNetUsers1] ON [Members] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Members_AspNetUsers2') AND object_id = OBJECT_ID(N'dbo.Members')
)
IF COL_LENGTH(N'dbo.Members', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Members_AspNetUsers2] ON [Members] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Members_Images') AND object_id = OBJECT_ID(N'dbo.Members')
)
IF COL_LENGTH(N'dbo.Members', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Members_Images] ON [Members] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Memberssss', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'UQ__Members__3F37B77A0E6494C5') AND object_id = OBJECT_ID(N'dbo.Memberssss')
)
IF COL_LENGTH(N'dbo.Memberssss', N'MemberEmail') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [UQ__Members__3F37B77A0E6494C5] ON [Memberssss] ([MemberEmail]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Membersssss', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Membersss_Images') AND object_id = OBJECT_ID(N'dbo.Membersssss')
)
IF COL_LENGTH(N'dbo.Membersssss', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Membersss_Images] ON [Membersssss] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programenrollments_programid_accountid_childid_unique') AND object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
IF COL_LENGTH(N'dbo.ProgramEnrollments', N'ProgramId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramEnrollments', N'AccountId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramEnrollments', N'ChildId') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programenrollments_programid_accountid_childid_unique] ON [ProgramEnrollments] ([ProgramId], [AccountId], [ChildId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programenrollments_programid_index') AND object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
IF COL_LENGTH(N'dbo.ProgramEnrollments', N'ProgramId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programenrollments_programid_index] ON [ProgramEnrollments] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programenrollments_accountid_index') AND object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
IF COL_LENGTH(N'dbo.ProgramEnrollments', N'AccountId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programenrollments_accountid_index] ON [ProgramEnrollments] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programenrollments_childid_index') AND object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
IF COL_LENGTH(N'dbo.ProgramEnrollments', N'ChildId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programenrollments_childid_index] ON [ProgramEnrollments] ([ChildId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programenrollments_enrollmentstate_index') AND object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
IF COL_LENGTH(N'dbo.ProgramEnrollments', N'EnrollmentState') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programenrollments_enrollmentstate_index] ON [ProgramEnrollments] ([EnrollmentState]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programmedia_programid_index') AND object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
IF COL_LENGTH(N'dbo.ProgramMedia', N'ProgramId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programmedia_programid_index] ON [ProgramMedia] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programmedia_mediatype_index') AND object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
IF COL_LENGTH(N'dbo.ProgramMedia', N'MediaType') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programmedia_mediatype_index] ON [ProgramMedia] ([MediaType]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programmedia_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
IF COL_LENGTH(N'dbo.ProgramMedia', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programmedia_statuscode_index] ON [ProgramMedia] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programmedia_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
IF COL_LENGTH(N'dbo.ProgramMedia', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programmedia_createdby_index] ON [ProgramMedia] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programmedia_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
IF COL_LENGTH(N'dbo.ProgramMedia', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programmedia_modifiedby_index] ON [ProgramMedia] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programparts_programid_code_unique') AND object_id = OBJECT_ID(N'dbo.ProgramParts')
)
IF COL_LENGTH(N'dbo.ProgramParts', N'ProgramId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramParts', N'Code') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programparts_programid_code_unique] ON [ProgramParts] ([ProgramId], [Code]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programparts_programid_index') AND object_id = OBJECT_ID(N'dbo.ProgramParts')
)
IF COL_LENGTH(N'dbo.ProgramParts', N'ProgramId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programparts_programid_index] ON [ProgramParts] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programparts_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramParts')
)
IF COL_LENGTH(N'dbo.ProgramParts', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programparts_statuscode_index] ON [ProgramParts] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programparts_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramParts')
)
IF COL_LENGTH(N'dbo.ProgramParts', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programparts_createdby_index] ON [ProgramParts] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programparts_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramParts')
)
IF COL_LENGTH(N'dbo.ProgramParts', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programparts_modifiedby_index] ON [ProgramParts] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionoptions_programquestionid_value_unique') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
)
IF COL_LENGTH(N'dbo.ProgramQuestionOptions', N'ProgramQuestionId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramQuestionOptions', N'Value') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programquestionoptions_programquestionid_value_unique] ON [ProgramQuestionOptions] ([ProgramQuestionId], [Value]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionoptions_programquestionid_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
)
IF COL_LENGTH(N'dbo.ProgramQuestionOptions', N'ProgramQuestionId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionoptions_programquestionid_index] ON [ProgramQuestionOptions] ([ProgramQuestionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionoptions_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
)
IF COL_LENGTH(N'dbo.ProgramQuestionOptions', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionoptions_statuscode_index] ON [ProgramQuestionOptions] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionoptions_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
)
IF COL_LENGTH(N'dbo.ProgramQuestionOptions', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionoptions_createdby_index] ON [ProgramQuestionOptions] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionoptions_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
)
IF COL_LENGTH(N'dbo.ProgramQuestionOptions', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionoptions_modifiedby_index] ON [ProgramQuestionOptions] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionnaires_programstepid_code_version_unique') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
IF COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ProgramStepId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramQuestionnaires', N'Code') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramQuestionnaires', N'Version') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programquestionnaires_programstepid_code_version_unique] ON [ProgramQuestionnaires] ([ProgramStepId], [Code], [Version]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionnaires_programstepid_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
IF COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ProgramStepId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionnaires_programstepid_index] ON [ProgramQuestionnaires] ([ProgramStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionnaires_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
IF COL_LENGTH(N'dbo.ProgramQuestionnaires', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionnaires_statuscode_index] ON [ProgramQuestionnaires] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionnaires_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
IF COL_LENGTH(N'dbo.ProgramQuestionnaires', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionnaires_createdby_index] ON [ProgramQuestionnaires] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestionnaires_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
IF COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestionnaires_modifiedby_index] ON [ProgramQuestionnaires] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_programquestionnaireid_code_unique') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'ProgramQuestionnaireId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramQuestions', N'Code') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programquestions_programquestionnaireid_code_unique] ON [ProgramQuestions] ([ProgramQuestionnaireId], [Code]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_programquestionnaireid_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'ProgramQuestionnaireId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestions_programquestionnaireid_index] ON [ProgramQuestions] ([ProgramQuestionnaireId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_questiontype_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'QuestionType') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestions_questiontype_index] ON [ProgramQuestions] ([QuestionType]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestions_statuscode_index] ON [ProgramQuestions] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestions_createdby_index] ON [ProgramQuestions] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programquestions_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
IF COL_LENGTH(N'dbo.ProgramQuestions', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programquestions_modifiedby_index] ON [ProgramQuestions] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponseOptions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'pro_resp_opt_resp_qopt_uq') AND object_id = OBJECT_ID(N'dbo.ProgramResponseOptions')
)
IF COL_LENGTH(N'dbo.ProgramResponseOptions', N'ProgramResponseId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramResponseOptions', N'ProgramQuestionOptionId') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [pro_resp_opt_resp_qopt_uq] ON [ProgramResponseOptions] ([ProgramResponseId], [ProgramQuestionOptionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programresponses_programsubmissionid_programquestionid_unique') AND object_id = OBJECT_ID(N'dbo.ProgramResponses')
)
IF COL_LENGTH(N'dbo.ProgramResponses', N'ProgramSubmissionId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramResponses', N'ProgramQuestionId') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programresponses_programsubmissionid_programquestionid_unique] ON [ProgramResponses] ([ProgramSubmissionId], [ProgramQuestionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programresponses_programsubmissionid_index') AND object_id = OBJECT_ID(N'dbo.ProgramResponses')
)
IF COL_LENGTH(N'dbo.ProgramResponses', N'ProgramSubmissionId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programresponses_programsubmissionid_index] ON [ProgramResponses] ([ProgramSubmissionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programresponses_programquestionid_index') AND object_id = OBJECT_ID(N'dbo.ProgramResponses')
)
IF COL_LENGTH(N'dbo.ProgramResponses', N'ProgramQuestionId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programresponses_programquestionid_index] ON [ProgramResponses] ([ProgramQuestionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programresponses_responsetype_index') AND object_id = OBJECT_ID(N'dbo.ProgramResponses')
)
IF COL_LENGTH(N'dbo.ProgramResponses', N'ResponseType') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programresponses_responsetype_index] ON [ProgramResponses] ([ResponseType]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_programpartid_code_unique') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'ProgramPartId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramSections', N'Code') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programsections_programpartid_code_unique] ON [ProgramSections] ([ProgramPartId], [Code]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_programpartid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'ProgramPartId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsections_programpartid_index] ON [ProgramSections] ([ProgramPartId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_parentsectionid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'ParentSectionId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsections_parentsectionid_index] ON [ProgramSections] ([ParentSectionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsections_statuscode_index] ON [ProgramSections] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsections_createdby_index] ON [ProgramSections] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsections_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramSections')
)
IF COL_LENGTH(N'dbo.ProgramSections', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsections_modifiedby_index] ON [ProgramSections] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_programstepid_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ProgramStepId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_programstepid_index] ON [ProgramStepContents] ([ProgramStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_parentcontentid_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ParentContentId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_parentcontentid_index] ON [ProgramStepContents] ([ParentContentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_programmediaid_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ProgramMediaId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_programmediaid_index] ON [ProgramStepContents] ([ProgramMediaId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_thumbnailmediaid_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ThumbnailMediaId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_thumbnailmediaid_index] ON [ProgramStepContents] ([ThumbnailMediaId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_contenttype_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ContentType') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_contenttype_index] ON [ProgramStepContents] ([ContentType]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_statuscode_index] ON [ProgramStepContents] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_createdby_index] ON [ProgramStepContents] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programstepcontents_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
IF COL_LENGTH(N'dbo.ProgramStepContents', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programstepcontents_modifiedby_index] ON [ProgramStepContents] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_programsectionid_code_unique') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'ProgramSectionId') IS NOT NULL AND COL_LENGTH(N'dbo.ProgramSteps', N'Code') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programsteps_programsectionid_code_unique] ON [ProgramSteps] ([ProgramSectionId], [Code]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_programsectionid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'ProgramSectionId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsteps_programsectionid_index] ON [ProgramSteps] ([ProgramSectionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_steptype_index') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'StepType') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsteps_steptype_index] ON [ProgramSteps] ([StepType]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsteps_statuscode_index] ON [ProgramSteps] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsteps_createdby_index] ON [ProgramSteps] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsteps_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
IF COL_LENGTH(N'dbo.ProgramSteps', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsteps_modifiedby_index] ON [ProgramSteps] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsubmissions_programquestionnaireid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
)
IF COL_LENGTH(N'dbo.ProgramSubmissions', N'ProgramQuestionnaireId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsubmissions_programquestionnaireid_index] ON [ProgramSubmissions] ([ProgramQuestionnaireId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsubmissions_accountid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
)
IF COL_LENGTH(N'dbo.ProgramSubmissions', N'AccountId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsubmissions_accountid_index] ON [ProgramSubmissions] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsubmissions_childid_index') AND object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
)
IF COL_LENGTH(N'dbo.ProgramSubmissions', N'ChildId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsubmissions_childid_index] ON [ProgramSubmissions] ([ChildId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programsubmissions_submissionstate_index') AND object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
)
IF COL_LENGTH(N'dbo.ProgramSubmissions', N'SubmissionState') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programsubmissions_submissionstate_index] ON [ProgramSubmissions] ([SubmissionState]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramTranscriptCues', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programtranscriptcues_programstepcontentid_index') AND object_id = OBJECT_ID(N'dbo.ProgramTranscriptCues')
)
IF COL_LENGTH(N'dbo.ProgramTranscriptCues', N'ProgramStepContentId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programtranscriptcues_programstepcontentid_index] ON [ProgramTranscriptCues] ([ProgramStepContentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramTranscriptCues', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programtranscriptcues_statuscode_index') AND object_id = OBJECT_ID(N'dbo.ProgramTranscriptCues')
)
IF COL_LENGTH(N'dbo.ProgramTranscriptCues', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programtranscriptcues_statuscode_index] ON [ProgramTranscriptCues] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramTranscriptCues', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programtranscriptcues_createdby_index') AND object_id = OBJECT_ID(N'dbo.ProgramTranscriptCues')
)
IF COL_LENGTH(N'dbo.ProgramTranscriptCues', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programtranscriptcues_createdby_index] ON [ProgramTranscriptCues] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramTranscriptCues', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programtranscriptcues_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.ProgramTranscriptCues')
)
IF COL_LENGTH(N'dbo.ProgramTranscriptCues', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programtranscriptcues_modifiedby_index] ON [ProgramTranscriptCues] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramUserProgress', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programuserprogress_programenrollmentid_unique') AND object_id = OBJECT_ID(N'dbo.ProgramUserProgress')
)
IF COL_LENGTH(N'dbo.ProgramUserProgress', N'ProgramEnrollmentId') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programuserprogress_programenrollmentid_unique] ON [ProgramUserProgress] ([ProgramEnrollmentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramUserProgress', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programuserprogress_currentstepid_index') AND object_id = OBJECT_ID(N'dbo.ProgramUserProgress')
)
IF COL_LENGTH(N'dbo.ProgramUserProgress', N'CurrentStepId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programuserprogress_currentstepid_index] ON [ProgramUserProgress] ([CurrentStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_code_unique') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'Code') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programs_code_unique] ON [Programs] ([Code]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_slug_unique') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'Slug') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [programs_slug_unique] ON [Programs] ([Slug]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_publishstate_index') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'PublishState') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programs_publishstate_index] ON [Programs] ([PublishState]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_statuscode_index') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'StatusCode') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programs_statuscode_index] ON [Programs] ([StatusCode]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_createdby_index') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programs_createdby_index] ON [Programs] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'programs_modifiedby_index') AND object_id = OBJECT_ID(N'dbo.Programs')
)
IF COL_LENGTH(N'dbo.Programs', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [programs_modifiedby_index] ON [Programs] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Services_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Services')
)
IF COL_LENGTH(N'dbo.Services', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Services_AspNetUsers] ON [Services] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Services_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Services')
)
IF COL_LENGTH(N'dbo.Services', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Services_AspNetUsers1] ON [Services] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Services_Images') AND object_id = OBJECT_ID(N'dbo.Services')
)
IF COL_LENGTH(N'dbo.Services', N'ImageId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Services_Images] ON [Services] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Sessions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Sessions_RequestStatuses') AND object_id = OBJECT_ID(N'dbo.Sessions')
)
IF COL_LENGTH(N'dbo.Sessions', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Sessions_RequestStatuses] ON [Sessions] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Videos_AspNetUsers') AND object_id = OBJECT_ID(N'dbo.Videos')
)
IF COL_LENGTH(N'dbo.Videos', N'CreatedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Videos_AspNetUsers] ON [Videos] ([CreatedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Videos_AspNetUsers1') AND object_id = OBJECT_ID(N'dbo.Videos')
)
IF COL_LENGTH(N'dbo.Videos', N'ModifiedBy') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Videos_AspNetUsers1] ON [Videos] ([ModifiedBy]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'FK_Videos_Galleries') AND object_id = OBJECT_ID(N'dbo.Videos')
)
IF COL_LENGTH(N'dbo.Videos', N'GalleryId') IS NOT NULL
BEGIN TRY
    CREATE INDEX [FK_Videos_Galleries] ON [Videos] ([GalleryId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.admin_audit_events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'admin_audit_events_laravel_user_id_index') AND object_id = OBJECT_ID(N'dbo.admin_audit_events')
)
IF COL_LENGTH(N'dbo.admin_audit_events', N'laravel_user_id') IS NOT NULL
BEGIN TRY
    CREATE INDEX [admin_audit_events_laravel_user_id_index] ON [admin_audit_events] ([laravel_user_id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.admin_audit_events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'admin_audit_events_subject_key_index') AND object_id = OBJECT_ID(N'dbo.admin_audit_events')
)
IF COL_LENGTH(N'dbo.admin_audit_events', N'subject_key') IS NOT NULL
BEGIN TRY
    CREATE INDEX [admin_audit_events_subject_key_index] ON [admin_audit_events] ([subject_key]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.cache', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'cache_expiration_index') AND object_id = OBJECT_ID(N'dbo.cache')
)
IF COL_LENGTH(N'dbo.cache', N'expiration') IS NOT NULL
BEGIN TRY
    CREATE INDEX [cache_expiration_index] ON [cache] ([expiration]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.cache_locks', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'cache_locks_expiration_index') AND object_id = OBJECT_ID(N'dbo.cache_locks')
)
IF COL_LENGTH(N'dbo.cache_locks', N'expiration') IS NOT NULL
BEGIN TRY
    CREATE INDEX [cache_locks_expiration_index] ON [cache_locks] ([expiration]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.failed_jobs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'failed_jobs_uuid_unique') AND object_id = OBJECT_ID(N'dbo.failed_jobs')
)
IF COL_LENGTH(N'dbo.failed_jobs', N'uuid') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [failed_jobs_uuid_unique] ON [failed_jobs] ([uuid]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.jobs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'jobs_queue_index') AND object_id = OBJECT_ID(N'dbo.jobs')
)
IF COL_LENGTH(N'dbo.jobs', N'queue') IS NOT NULL
BEGIN TRY
    CREATE INDEX [jobs_queue_index] ON [jobs] ([queue]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.laravel_sessions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'laravel_sessions_last_activity_index') AND object_id = OBJECT_ID(N'dbo.laravel_sessions')
)
IF COL_LENGTH(N'dbo.laravel_sessions', N'last_activity') IS NOT NULL
BEGIN TRY
    CREATE INDEX [laravel_sessions_last_activity_index] ON [laravel_sessions] ([last_activity]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.laravel_sessions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'laravel_sessions_user_id_index') AND object_id = OBJECT_ID(N'dbo.laravel_sessions')
)
IF COL_LENGTH(N'dbo.laravel_sessions', N'user_id') IS NOT NULL
BEGIN TRY
    CREATE INDEX [laravel_sessions_user_id_index] ON [laravel_sessions] ([user_id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.laravel_users', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'laravel_users_email_unique') AND object_id = OBJECT_ID(N'dbo.laravel_users')
)
IF COL_LENGTH(N'dbo.laravel_users', N'email') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [laravel_users_email_unique] ON [laravel_users] ([email]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.laravel_users', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'laravel_users_username_unique') AND object_id = OBJECT_ID(N'dbo.laravel_users')
)
IF COL_LENGTH(N'dbo.laravel_users', N'username') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [laravel_users_username_unique] ON [laravel_users] ([username]) WHERE [username] IS NOT NULL;
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.personal_access_tokens', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'personal_access_tokens_token_unique') AND object_id = OBJECT_ID(N'dbo.personal_access_tokens')
)
IF COL_LENGTH(N'dbo.personal_access_tokens', N'token') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [personal_access_tokens_token_unique] ON [personal_access_tokens] ([token]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.personal_access_tokens', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'personal_access_tokens_expires_at_index') AND object_id = OBJECT_ID(N'dbo.personal_access_tokens')
)
IF COL_LENGTH(N'dbo.personal_access_tokens', N'expires_at') IS NOT NULL
BEGIN TRY
    CREATE INDEX [personal_access_tokens_expires_at_index] ON [personal_access_tokens] ([expires_at]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.personal_access_tokens', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'personal_access_tokens_tokenable_type_tokenable_id_index') AND object_id = OBJECT_ID(N'dbo.personal_access_tokens')
)
IF COL_LENGTH(N'dbo.personal_access_tokens', N'tokenable_type') IS NOT NULL AND COL_LENGTH(N'dbo.personal_access_tokens', N'tokenable_id') IS NOT NULL
BEGIN TRY
    CREATE INDEX [personal_access_tokens_tokenable_type_tokenable_id_index] ON [personal_access_tokens] ([tokenable_type], [tokenable_id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.sysdiagrams', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE LOWER(name) = LOWER(N'UK_principal_name') AND object_id = OBJECT_ID(N'dbo.sysdiagrams')
)
IF COL_LENGTH(N'dbo.sysdiagrams', N'principal_id') IS NOT NULL AND COL_LENGTH(N'dbo.sysdiagrams', N'name') IS NOT NULL
BEGIN TRY
    CREATE UNIQUE INDEX [UK_principal_name] ON [sysdiagrams] ([principal_id], [name]);
END TRY
BEGIN CATCH
END CATCH
GO

IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Articles_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Articles')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Articles', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Articles] WITH NOCHECK ADD CONSTRAINT [FK_Articles_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Articles_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Articles')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Articles', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Articles] WITH NOCHECK ADD CONSTRAINT [FK_Articles_AspNetUsers1] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Articles', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Articles_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Articles')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Articles', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Articles] WITH NOCHECK ADD CONSTRAINT [FK_Articles_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetRoleClaims', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetRoles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetRoleClaims_AspNetRoles')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetRoleClaims')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RoleId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetRoles')
)
AND COL_LENGTH(N'dbo.AspNetRoleClaims', N'RoleId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetRoles', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetRoleClaims] WITH NOCHECK ADD CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserClaims', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetUserClaims_AspNetUsers_UserId')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetUserClaims')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'UserId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.AspNetUserClaims', N'UserId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetUserClaims] WITH NOCHECK ADD CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserLogins', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetUserLogins_AspNetUsers_UserId')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetUserLogins')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'UserId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.AspNetUserLogins', N'UserId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetUserLogins] WITH NOCHECK ADD CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserRoles', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetRoles', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetUserRoles_AspNetRoles_RoleId')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetUserRoles')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RoleId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetRoles')
)
AND COL_LENGTH(N'dbo.AspNetUserRoles', N'RoleId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetRoles', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetUserRoles] WITH NOCHECK ADD CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserRoles', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetUserRoles_AspNetUsers_UserId')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetUserRoles')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'UserId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.AspNetUserRoles', N'UserId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetUserRoles] WITH NOCHECK ADD CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.AspNetUserTokens', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_AspNetUserTokens_AspNetUsers_UserId')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.AspNetUserTokens')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'UserId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.AspNetUserTokens', N'UserId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [AspNetUserTokens] WITH NOCHECK ADD CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Children_Files')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Children')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Children', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Children] WITH NOCHECK ADD CONSTRAINT [FK_Children_Files] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Children_Parents')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Children')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ParentId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Members')
)
AND COL_LENGTH(N'dbo.Children', N'ParentId') IS NOT NULL
AND COL_LENGTH(N'dbo.Members', N'AccountId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Children] WITH NOCHECK ADD CONSTRAINT [FK_Children_Parents] FOREIGN KEY ([ParentId]) REFERENCES [Members] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Children', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.RequestStatuses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Children_RequestStatuses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Children')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RequestStatusId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.RequestStatuses')
)
AND COL_LENGTH(N'dbo.Children', N'RequestStatusId') IS NOT NULL
AND COL_LENGTH(N'dbo.RequestStatuses', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Children] WITH NOCHECK ADD CONSTRAINT [FK_Children_RequestStatuses] FOREIGN KEY ([RequestStatusId]) REFERENCES [RequestStatuses] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Consultations', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.RequestStatuses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Consultations_RequestStatuses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Consultations')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RequestStatusId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.RequestStatuses')
)
AND COL_LENGTH(N'dbo.Consultations', N'RequestStatusId') IS NOT NULL
AND COL_LENGTH(N'dbo.RequestStatuses', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Consultations] WITH NOCHECK ADD CONSTRAINT [FK_Consultations_RequestStatuses] FOREIGN KEY ([RequestStatusId]) REFERENCES [RequestStatuses] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseMaterials', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_CourseMaterials_Courses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.CourseMaterials')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CourseId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Courses')
)
AND COL_LENGTH(N'dbo.CourseMaterials', N'CourseId') IS NOT NULL
AND COL_LENGTH(N'dbo.Courses', N'CourseId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [CourseMaterials] WITH NOCHECK ADD CONSTRAINT [FK_CourseMaterials_Courses] FOREIGN KEY ([CourseId]) REFERENCES [Courses] ([CourseId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseMaterials', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_CourseMaterials_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.CourseMaterials')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.CourseMaterials', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [CourseMaterials] WITH NOCHECK ADD CONSTRAINT [FK_CourseMaterials_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseRegistrations', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_CourseRegistrations_Courses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.CourseRegistrations')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CourseId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Courses')
)
AND COL_LENGTH(N'dbo.CourseRegistrations', N'CourseId') IS NOT NULL
AND COL_LENGTH(N'dbo.Courses', N'CourseId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [CourseRegistrations] WITH NOCHECK ADD CONSTRAINT [FK_CourseRegistrations_Courses] FOREIGN KEY ([CourseId]) REFERENCES [Courses] ([CourseId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.CourseRegistrations', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Trainees', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_CourseRegistrations_Trainees')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.CourseRegistrations')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'AccountId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Trainees')
)
AND COL_LENGTH(N'dbo.CourseRegistrations', N'AccountId') IS NOT NULL
AND COL_LENGTH(N'dbo.Trainees', N'AccountId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [CourseRegistrations] WITH NOCHECK ADD CONSTRAINT [FK_CourseRegistrations_Trainees] FOREIGN KEY ([AccountId]) REFERENCES [Trainees] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Courses_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Courses')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Courses', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Courses] WITH NOCHECK ADD CONSTRAINT [FK_Courses_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Courses_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Courses')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Courses', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Courses] WITH NOCHECK ADD CONSTRAINT [FK_Courses_AspNetUsers1] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Courses', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Courses_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Courses')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Courses', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Courses] WITH NOCHECK ADD CONSTRAINT [FK_Courses_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Donations', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ContactInfo', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Donations_Addresses1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Donations')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ContactId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ContactInfo')
)
AND COL_LENGTH(N'dbo.Donations', N'ContactId') IS NOT NULL
AND COL_LENGTH(N'dbo.ContactInfo', N'ContactId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Donations] WITH NOCHECK ADD CONSTRAINT [FK_Donations_Addresses1] FOREIGN KEY ([ContactId]) REFERENCES [ContactInfo] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Donations', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.RequestStatuses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Donations_RequestStatuses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Donations')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RequestStatusId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.RequestStatuses')
)
AND COL_LENGTH(N'dbo.Donations', N'RequestStatusId') IS NOT NULL
AND COL_LENGTH(N'dbo.RequestStatuses', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Donations] WITH NOCHECK ADD CONSTRAINT [FK_Donations_RequestStatuses] FOREIGN KEY ([RequestStatusId]) REFERENCES [RequestStatuses] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_EventAttendances_Events')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.EventAttendees')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'EventId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Events')
)
AND COL_LENGTH(N'dbo.EventAttendees', N'EventId') IS NOT NULL
AND COL_LENGTH(N'dbo.Events', N'EventId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [EventAttendees] WITH NOCHECK ADD CONSTRAINT [FK_EventAttendances_Events] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ContactInfo', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_EventAttendees_ContactInfo')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.EventAttendees')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ContactId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ContactInfo')
)
AND COL_LENGTH(N'dbo.EventAttendees', N'ContactId') IS NOT NULL
AND COL_LENGTH(N'dbo.ContactInfo', N'ContactId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [EventAttendees] WITH NOCHECK ADD CONSTRAINT [FK_EventAttendees_ContactInfo] FOREIGN KEY ([ContactId]) REFERENCES [ContactInfo] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.EventAttendees', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.RequestStatuses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_EventAttendees_RequestStatuses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.EventAttendees')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RequestStatusId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.RequestStatuses')
)
AND COL_LENGTH(N'dbo.EventAttendees', N'RequestStatusId') IS NOT NULL
AND COL_LENGTH(N'dbo.RequestStatuses', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [EventAttendees] WITH NOCHECK ADD CONSTRAINT [FK_EventAttendees_RequestStatuses] FOREIGN KEY ([RequestStatusId]) REFERENCES [RequestStatuses] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ContactInfo', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Events_Addresses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Events')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ContactId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ContactInfo')
)
AND COL_LENGTH(N'dbo.Events', N'ContactId') IS NOT NULL
AND COL_LENGTH(N'dbo.ContactInfo', N'ContactId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Events] WITH NOCHECK ADD CONSTRAINT [FK_Events_Addresses] FOREIGN KEY ([ContactId]) REFERENCES [ContactInfo] ([ContactId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Events_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Events')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Events', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Events] WITH NOCHECK ADD CONSTRAINT [FK_Events_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Events_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Events')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Events', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Events] WITH NOCHECK ADD CONSTRAINT [FK_Events_AspNetUsers1] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Events', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Events_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Events')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Events', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Events] WITH NOCHECK ADD CONSTRAINT [FK_Events_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Consultations', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_FAQ s_Consultations')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Faqs')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'SpecialistId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Consultations')
)
AND COL_LENGTH(N'dbo.Faqs', N'SpecialistId') IS NOT NULL
AND COL_LENGTH(N'dbo.Consultations', N'ConsultationId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Faqs] WITH NOCHECK ADD CONSTRAINT [FK_FAQ s_Consultations] FOREIGN KEY ([SpecialistId]) REFERENCES [Consultations] ([ConsultationId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_FAQs_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Faqs')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Faqs', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Faqs] WITH NOCHECK ADD CONSTRAINT [FK_FAQs_AspNetUsers] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Faqs', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_FAQs_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Faqs')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Faqs', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Faqs] WITH NOCHECK ADD CONSTRAINT [FK_FAQs_AspNetUsers1] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Galleries_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Galleries')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Galleries', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Galleries] WITH NOCHECK ADD CONSTRAINT [FK_Galleries_AspNetUsers] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Galleries_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Galleries')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Galleries', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Galleries] WITH NOCHECK ADD CONSTRAINT [FK_Galleries_AspNetUsers1] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Images_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Images')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Images', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Images] WITH NOCHECK ADD CONSTRAINT [FK_Images_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Images_Galleries')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Images')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'GalleryId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Galleries')
)
AND COL_LENGTH(N'dbo.Images', N'GalleryId') IS NOT NULL
AND COL_LENGTH(N'dbo.Galleries', N'GalleryId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Images] WITH NOCHECK ADD CONSTRAINT [FK_Images_Galleries] FOREIGN KEY ([GalleryId]) REFERENCES [Galleries] ([GalleryId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Members_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Members')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Members', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Members] WITH NOCHECK ADD CONSTRAINT [FK_Members_AspNetUsers1] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Members_AspNetUsers2')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Members')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Members', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Members] WITH NOCHECK ADD CONSTRAINT [FK_Members_AspNetUsers2] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Members_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Members')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Members', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Members] WITH NOCHECK ADD CONSTRAINT [FK_Members_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Membersssss', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Membersss_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Membersssss')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Membersssss', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Membersssss] WITH NOCHECK ADD CONSTRAINT [FK_Membersss_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Parents', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Parents_Members')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Parents')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'AccountId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Members')
)
AND COL_LENGTH(N'dbo.Parents', N'AccountId') IS NOT NULL
AND COL_LENGTH(N'dbo.Members', N'AccountId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Parents] WITH NOCHECK ADD CONSTRAINT [FK_Parents_Members] FOREIGN KEY ([AccountId]) REFERENCES [Members] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programenrollments_programid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Programs')
)
AND COL_LENGTH(N'dbo.ProgramEnrollments', N'ProgramId') IS NOT NULL
AND COL_LENGTH(N'dbo.Programs', N'ProgramId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramEnrollments] WITH NOCHECK ADD CONSTRAINT [programenrollments_programid_foreign] FOREIGN KEY ([ProgramId]) REFERENCES [Programs] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programmedia_programid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramMedia')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Programs')
)
AND COL_LENGTH(N'dbo.ProgramMedia', N'ProgramId') IS NOT NULL
AND COL_LENGTH(N'dbo.Programs', N'ProgramId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramMedia] WITH NOCHECK ADD CONSTRAINT [programmedia_programid_foreign] FOREIGN KEY ([ProgramId]) REFERENCES [Programs] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Programs', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programparts_programid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramParts')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Programs')
)
AND COL_LENGTH(N'dbo.ProgramParts', N'ProgramId') IS NOT NULL
AND COL_LENGTH(N'dbo.Programs', N'ProgramId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramParts] WITH NOCHECK ADD CONSTRAINT [programparts_programid_foreign] FOREIGN KEY ([ProgramId]) REFERENCES [Programs] ([ProgramId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programquestionnaires_programstepid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramStepId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
AND COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ProgramStepId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramSteps', N'ProgramStepId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramQuestionnaires] WITH NOCHECK ADD CONSTRAINT [programquestionnaires_programstepid_foreign] FOREIGN KEY ([ProgramStepId]) REFERENCES [ProgramSteps] ([ProgramStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestionOptions', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programquestionoptions_programquestionid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramQuestionOptions')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramQuestionId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
AND COL_LENGTH(N'dbo.ProgramQuestionOptions', N'ProgramQuestionId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramQuestions', N'ProgramQuestionId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramQuestionOptions] WITH NOCHECK ADD CONSTRAINT [programquestionoptions_programquestionid_foreign] FOREIGN KEY ([ProgramQuestionId]) REFERENCES [ProgramQuestions] ([ProgramQuestionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programquestions_programquestionnaireid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramQuestions')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramQuestionnaireId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
AND COL_LENGTH(N'dbo.ProgramQuestions', N'ProgramQuestionnaireId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ProgramQuestionnaireId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramQuestions] WITH NOCHECK ADD CONSTRAINT [programquestions_programquestionnaireid_foreign] FOREIGN KEY ([ProgramQuestionnaireId]) REFERENCES [ProgramQuestionnaires] ([ProgramQuestionnaireId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramQuestions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programresponses_programquestionid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramResponses')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramQuestionId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramQuestions')
)
AND COL_LENGTH(N'dbo.ProgramResponses', N'ProgramQuestionId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramQuestions', N'ProgramQuestionId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramResponses] WITH NOCHECK ADD CONSTRAINT [programresponses_programquestionid_foreign] FOREIGN KEY ([ProgramQuestionId]) REFERENCES [ProgramQuestions] ([ProgramQuestionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramResponses', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programresponses_programsubmissionid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramResponses')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramSubmissionId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
)
AND COL_LENGTH(N'dbo.ProgramResponses', N'ProgramSubmissionId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramSubmissions', N'ProgramSubmissionId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramResponses] WITH NOCHECK ADD CONSTRAINT [programresponses_programsubmissionid_foreign] FOREIGN KEY ([ProgramSubmissionId]) REFERENCES [ProgramSubmissions] ([ProgramSubmissionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramParts', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programsections_programpartid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramSections')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramPartId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramParts')
)
AND COL_LENGTH(N'dbo.ProgramSections', N'ProgramPartId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramParts', N'ProgramPartId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramSections] WITH NOCHECK ADD CONSTRAINT [programsections_programpartid_foreign] FOREIGN KEY ([ProgramPartId]) REFERENCES [ProgramParts] ([ProgramPartId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programstepcontents_programmediaid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramStepContents')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramMediaId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
AND COL_LENGTH(N'dbo.ProgramStepContents', N'ProgramMediaId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramMedia', N'ProgramMediaId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramStepContents] WITH NOCHECK ADD CONSTRAINT [programstepcontents_programmediaid_foreign] FOREIGN KEY ([ProgramMediaId]) REFERENCES [ProgramMedia] ([ProgramMediaId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programstepcontents_programstepid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramStepContents')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramStepId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
AND COL_LENGTH(N'dbo.ProgramStepContents', N'ProgramStepId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramSteps', N'ProgramStepId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramStepContents] WITH NOCHECK ADD CONSTRAINT [programstepcontents_programstepid_foreign] FOREIGN KEY ([ProgramStepId]) REFERENCES [ProgramSteps] ([ProgramStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramMedia', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programstepcontents_thumbnailmediaid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramStepContents')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ThumbnailMediaId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramMedia')
)
AND COL_LENGTH(N'dbo.ProgramStepContents', N'ThumbnailMediaId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramMedia', N'ProgramMediaId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramStepContents] WITH NOCHECK ADD CONSTRAINT [programstepcontents_thumbnailmediaid_foreign] FOREIGN KEY ([ThumbnailMediaId]) REFERENCES [ProgramMedia] ([ProgramMediaId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramSections', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programsteps_programsectionid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramSteps')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramSectionId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramSections')
)
AND COL_LENGTH(N'dbo.ProgramSteps', N'ProgramSectionId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramSections', N'ProgramSectionId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramSteps] WITH NOCHECK ADD CONSTRAINT [programsteps_programsectionid_foreign] FOREIGN KEY ([ProgramSectionId]) REFERENCES [ProgramSections] ([ProgramSectionId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramSubmissions', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramQuestionnaires', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programsubmissions_programquestionnaireid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramSubmissions')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramQuestionnaireId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramQuestionnaires')
)
AND COL_LENGTH(N'dbo.ProgramSubmissions', N'ProgramQuestionnaireId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramQuestionnaires', N'ProgramQuestionnaireId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramSubmissions] WITH NOCHECK ADD CONSTRAINT [programsubmissions_programquestionnaireid_foreign] FOREIGN KEY ([ProgramQuestionnaireId]) REFERENCES [ProgramQuestionnaires] ([ProgramQuestionnaireId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramTranscriptCues', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramStepContents', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programtranscriptcues_programstepcontentid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramTranscriptCues')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramStepContentId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramStepContents')
)
AND COL_LENGTH(N'dbo.ProgramTranscriptCues', N'ProgramStepContentId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramStepContents', N'ProgramStepContentId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramTranscriptCues] WITH NOCHECK ADD CONSTRAINT [programtranscriptcues_programstepcontentid_foreign] FOREIGN KEY ([ProgramStepContentId]) REFERENCES [ProgramStepContents] ([ProgramStepContentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramUserProgress', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramSteps', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programuserprogress_currentstepid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramUserProgress')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CurrentStepId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramSteps')
)
AND COL_LENGTH(N'dbo.ProgramUserProgress', N'CurrentStepId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramSteps', N'ProgramStepId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramUserProgress] WITH NOCHECK ADD CONSTRAINT [programuserprogress_currentstepid_foreign] FOREIGN KEY ([CurrentStepId]) REFERENCES [ProgramSteps] ([ProgramStepId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ProgramUserProgress', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.ProgramEnrollments', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'programuserprogress_programenrollmentid_foreign')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ProgramUserProgress')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ProgramEnrollmentId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.ProgramEnrollments')
)
AND COL_LENGTH(N'dbo.ProgramUserProgress', N'ProgramEnrollmentId') IS NOT NULL
AND COL_LENGTH(N'dbo.ProgramEnrollments', N'ProgramEnrollmentId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ProgramUserProgress] WITH NOCHECK ADD CONSTRAINT [programuserprogress_programenrollmentid_foreign] FOREIGN KEY ([ProgramEnrollmentId]) REFERENCES [ProgramEnrollments] ([ProgramEnrollmentId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.ResetPasswords', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_ResetPasswords_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.ResetPasswords')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'UserId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.ResetPasswords', N'UserId') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [ResetPasswords] WITH NOCHECK ADD CONSTRAINT [FK_ResetPasswords_AspNetUsers] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Services_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Services')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Services', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Services] WITH NOCHECK ADD CONSTRAINT [FK_Services_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Services_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Services')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Services', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Services] WITH NOCHECK ADD CONSTRAINT [FK_Services_AspNetUsers1] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Images', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Services_Images')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Services')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ImageId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Images')
)
AND COL_LENGTH(N'dbo.Services', N'ImageId') IS NOT NULL
AND COL_LENGTH(N'dbo.Images', N'ImageId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Services] WITH NOCHECK ADD CONSTRAINT [FK_Services_Images] FOREIGN KEY ([ImageId]) REFERENCES [Images] ([ImageId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Sessions', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.RequestStatuses', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Sessions_RequestStatuses')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Sessions')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'RequestStatusId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.RequestStatuses')
)
AND COL_LENGTH(N'dbo.Sessions', N'RequestStatusId') IS NOT NULL
AND COL_LENGTH(N'dbo.RequestStatuses', N'RequestStatusId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Sessions] WITH NOCHECK ADD CONSTRAINT [FK_Sessions_RequestStatuses] FOREIGN KEY ([RequestStatusId]) REFERENCES [RequestStatuses] ([RequestStatusId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Specialists', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Specialists_Members')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Specialists')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'AccountId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Members')
)
AND COL_LENGTH(N'dbo.Specialists', N'AccountId') IS NOT NULL
AND COL_LENGTH(N'dbo.Members', N'AccountId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Specialists] WITH NOCHECK ADD CONSTRAINT [FK_Specialists_Members] FOREIGN KEY ([AccountId]) REFERENCES [Members] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Trainees', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Members', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Trainees_Members')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Trainees')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'AccountId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Members')
)
AND COL_LENGTH(N'dbo.Trainees', N'AccountId') IS NOT NULL
AND COL_LENGTH(N'dbo.Members', N'AccountId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Trainees] WITH NOCHECK ADD CONSTRAINT [FK_Trainees_Members] FOREIGN KEY ([AccountId]) REFERENCES [Members] ([AccountId]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Videos_AspNetUsers')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Videos')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'CreatedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Videos', N'CreatedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Videos] WITH NOCHECK ADD CONSTRAINT [FK_Videos_AspNetUsers] FOREIGN KEY ([CreatedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.AspNetUsers', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Videos_AspNetUsers1')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Videos')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'ModifiedBy'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.AspNetUsers')
)
AND COL_LENGTH(N'dbo.Videos', N'ModifiedBy') IS NOT NULL
AND COL_LENGTH(N'dbo.AspNetUsers', N'Id') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Videos] WITH NOCHECK ADD CONSTRAINT [FK_Videos_AspNetUsers1] FOREIGN KEY ([ModifiedBy]) REFERENCES [AspNetUsers] ([Id]);
END TRY
BEGIN CATCH
END CATCH
GO
IF OBJECT_ID(N'dbo.Videos', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.Galleries', N'U') IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys WHERE LOWER(name) = LOWER(N'FK_Videos_Galleries')
)
AND NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE fk.parent_object_id = OBJECT_ID(N'dbo.Videos')
      AND COL_NAME(fkc.parent_object_id, fkc.parent_column_id) = N'GalleryId'
      AND fk.referenced_object_id = OBJECT_ID(N'dbo.Galleries')
)
AND COL_LENGTH(N'dbo.Videos', N'GalleryId') IS NOT NULL
AND COL_LENGTH(N'dbo.Galleries', N'GalleryId') IS NOT NULL
BEGIN TRY
    ALTER TABLE [Videos] WITH NOCHECK ADD CONSTRAINT [FK_Videos_Galleries] FOREIGN KEY ([GalleryId]) REFERENCES [Galleries] ([GalleryId]);
END TRY
BEGIN CATCH
END CATCH
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'CourseRegistrationViews')
)
EXEC(N'CREATE VIEW [CourseRegistrationViews] AS select [creg].[CourseRegistrationId] AS [CourseRegistrationId],[creg].[RequestStatusId] AS [RequestStatusId],[rs].[RequestStatusName] AS [RequestStatusName],[u].[Id] AS [UserId],[c].[CourseId] AS [CourseId],[c].[CourseTitleAR] AS [CourseTitleAR],[c].[CourseTitleEN] AS [CourseTitleEN],[m].[AccountId] AS [AccountId],[m].[FirstName] AS [FirstName],[m].[MiddleName] AS [MiddleName],[m].[LastName] AS [LastName],[m].[BirthDate] AS [BirthDate],[m].[ContactId] AS [ContactId],[m].[ImageId] AS [ImageId],[ci].[City] AS [City],[ci].[Address1] AS [Address1],[ci].[Address2] AS [Address2],[ci].[Email] AS [Email],[ci].[Phone1] AS [Phone1],[ci].[Phone2] AS [Phone2],[ci].[WhatsApp] AS [WhatsApp],[creg].[CreatedBy] AS [CreatedBy],[creg].[CreatedOn] AS [CreatedOn],[creg].[ModifiedBy] AS [ModifiedBy],[creg].[ModifiedOn] AS [ModifiedOn],[creg].[StatusCode] AS [StatusCode] from (((((([CourseRegistrations] [creg] join [Courses] [c] on([c].[CourseId] = [creg].[CourseId])) join [Trainees] [t] on([t].[AccountId] = [creg].[AccountId])) join [Members] [m] on([m].[AccountId] = [t].[AccountId])) join [AspNetUsers] [u] on([u].[AccountId] = [m].[AccountId])) join [ContactInfo] [ci] on([ci].[ContactId] = [m].[ContactId])) left join [RequestStatuses] [rs] on([rs].[RequestStatusId] = [creg].[RequestStatusId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'ParentViews')
)
EXEC(N'CREATE VIEW [ParentViews] AS select [m].[AccountId] AS [AccountId],[m].[FirstName] AS [FirstName],[m].[MiddleName] AS [MiddleName],[m].[LastName] AS [LastName],[m].[BirthDate] AS [BirthDate],[m].[ContactId] AS [ContactId],[m].[ImageId] AS [ImageId],[m].[RequestStatusId] AS [RequestStatusId],[co].[Phone1] AS [Phone1],[co].[Phone2] AS [Phone2],[co].[Address1] AS [Address1],[co].[Address2] AS [Address2],[co].[City] AS [City],[co].[Email] AS [Email],[co].[WhatsApp] AS [WhatsApp],[p].[Occupation] AS [Occupation],[p].[EducationDegree] AS [EducationDegree],[p].[RelationToChild] AS [RelationToChild],[p].[FamilyMembersNumber] AS [FamilyMembersNumber],[p].[IsHasFamilyCases] AS [IsHasFamilyCases],[p].[RelationWithFamilyCase] AS [RelationWithFamilyCase],[p].[IsInReceiveNewsEmail] AS [IsInReceiveNewsEmail],[p].[SocialCondition] AS [SocialCondition],[p].[SupportAndConsultationDesc] AS [SupportAndConsultationDesc],[p].[TopicSuggestions] AS [TopicSuggestions],[ch].[ChildId] AS [ChildId],[ch].[FirstName] AS [ChildFirstName],[ch].[MiddleName] AS [ChildMiddleName],[ch].[LastName] AS [ChildLastName],[ch].[BirthDate] AS [ChildBirthDate],[ch].[DisabilityType] AS [ChildDisabilityType],[ch].[ImageId] AS [ChildImageId],[ch].[RequestStatusId] AS [ChildRequestStatusId],[ch].[StatusCode] AS [ChildStatusCode],[m].[CreatedBy] AS [CreatedBy],[m].[CreatedOn] AS [CreatedOn],[m].[ModifiedBy] AS [ModifiedBy],[m].[ModifiedOn] AS [ModifiedOn],[m].[StatusCode] AS [StatusCode] from ((([Members] [m] join [Parents] [p] on([m].[AccountId] = [p].[AccountId])) join [ContactInfo] [co] on([m].[ContactId] = [co].[ContactId])) left join [Children] [ch] on([ch].[ParentId] = [m].[AccountId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'SpecialistViews')
)
EXEC(N'CREATE VIEW [SpecialistViews] AS select [m].[AccountId] AS [AccountId],[m].[FirstName] AS [FirstName],[m].[MiddleName] AS [MiddleName],[m].[LastName] AS [LastName],[m].[BirthDate] AS [BirthDate],[m].[ContactId] AS [ContactId],[m].[ImageId] AS [ImageId],[m].[RequestStatusId] AS [RequestStatusId],[co].[Phone1] AS [Phone1],[co].[Phone2] AS [Phone2],[co].[Address1] AS [Address1],[co].[Address2] AS [Address2],[co].[City] AS [City],[co].[Email] AS [Email],[co].[WhatsApp] AS [WhatsApp],[m].[CreatedBy] AS [CreatedBy],[m].[CreatedOn] AS [CreatedOn],[m].[ModifiedBy] AS [ModifiedBy],[m].[ModifiedOn] AS [ModifiedOn],[m].[StatusCode] AS [StatusCode] from (([Members] [m] join [Specialists] [s] on([m].[AccountId] = [s].[AccountId])) join [ContactInfo] [co] on([m].[ContactId] = [co].[ContactId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'TraineeViews')
)
EXEC(N'CREATE VIEW [TraineeViews] AS select [m].[AccountId] AS [AccountId],[m].[FirstName] AS [FirstName],[m].[MiddleName] AS [MiddleName],[m].[LastName] AS [LastName],[m].[BirthDate] AS [BirthDate],[m].[ContactId] AS [ContactId],[m].[ImageId] AS [ImageId],[m].[RequestStatusId] AS [RequestStatusId],[co].[Phone1] AS [Phone1],[co].[Phone2] AS [Phone2],[co].[Address1] AS [Address1],[co].[Address2] AS [Address2],[co].[City] AS [City],[co].[Email] AS [Email],[co].[WhatsApp] AS [WhatsApp],[m].[CreatedBy] AS [CreatedBy],[m].[CreatedOn] AS [CreatedOn],[m].[ModifiedBy] AS [ModifiedBy],[m].[ModifiedOn] AS [ModifiedOn],[m].[StatusCode] AS [StatusCode] from (([Members] [m] join [Trainees] [t] on([m].[AccountId] = [t].[AccountId])) join [ContactInfo] [co] on([m].[ContactId] = [co].[ContactId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'Users')
)
EXEC(N'CREATE VIEW [Users] AS select [u].[Id] AS [UserId],[a].[AccountId] AS [AccountId],[u].[Email] AS [Email],[u].[UserName] AS [UserName],[a].[FirstName] AS [AccountName],1 AS [StatusCode] from ([AspNetUsers] [u] left join [Members] [a] on([u].[AccountId] = [a].[AccountId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'articleViews')
)
EXEC(N'CREATE VIEW [articleViews] AS select [a].[ArticleId] AS [ArticleId],[a].[ArticleTitleAR] AS [ArticleTitleAR],[a].[ArticleTitleEN] AS [ArticleTitleEN],[a].[ArticleDescriptionAR] AS [ArticleDescriptionAR],[a].[ArticleDescriptionEN] AS [ArticleDescriptionEN],[a].[ImageId] AS [ImageId],[a].[SpecialistId] AS [SpecialistId],[a].[StatusCode] AS [StatusCode],[a].[CreatedBy] AS [CreatedBy],[a].[CreatedOn] AS [CreatedOn],[a].[ModifiedBy] AS [ModifiedBy],[a].[ModifiedOn] AS [ModifiedOn] from [Articles] [a]');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'sessionRequestViews')
)
EXEC(N'CREATE VIEW [sessionRequestViews] AS select [s].[SessionId] AS [SessionId],[s].[Date] AS [Date],[s].[StartTime] AS [StartTime],[s].[EndTime] AS [EndTime],[s].[Duration] AS [Duration],[s].[ParentPhone] AS [ParentPhone],[s].[ParentToAdminNote] AS [ParentToAdminNote],[s].[RequestStatusId] AS [RequestStatusId],[s].[StatusCode] AS [StatusCode],[m].[AccountId] AS [AccountId],[m].[FirstName] AS [FirstName],[m].[MiddleName] AS [MiddleName],[m].[LastName] AS [LastName],[m].[UserName] AS [UserName],[m].[ContactId] AS [ContactId],[m].[MembershipTypeId] AS [MembershipTypeId],[c].[FirstName] AS [ChildFirstName],[c].[LastName] AS [ChildLastName],[c].[BirthDate] AS [BirthDate],[c].[DisabilityType] AS [DisabilityType],[c].[ParentId] AS [ParentId],[c].[CreatedBy] AS [CreatedBy],[c].[ModifiedBy] AS [ModifiedBy],[s].[CreatedOn] AS [CreatedOn],[s].[ModifiedOn] AS [ModifiedOn],[rq].[RequestStatusName] AS [RequestStatusName] from ((([Sessions] [s] join [Members] [m] on([s].[CreatedBy] = [m].[AccountId])) join [Children] [c] on([c].[ParentId] = [m].[AccountId])) join [RequestStatuses] [rq] on([s].[RequestStatusId] = [rq].[RequestStatusId]))');
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND LOWER(name) = LOWER(N'sessionRequestViewsss')
)
EXEC(N'CREATE VIEW [sessionRequestViewsss] AS select [s].[SessionId] AS [SessionId],[s].[Date] AS [Date],[s].[Duration] AS [Duration],[s].[StartTime] AS [StartTime],[s].[EndTime] AS [EndTime],[s].[ParentToAdminNote] AS [ParentToAdminNote],[s].[RequestStatusId] AS [RequestStatusId],[s].[ParentPhone] AS [Phone1],[pv].[FirstName] AS [FirstName],[pv].[LastName] AS [LastName],[pv].[BirthDate] AS [BirthDate],[pv].[Address1] AS [Address1],[pv].[Address2] AS [Address2],[pv].[Phone2] AS [Phone2],[pv].[WhatsApp] AS [WhatsApp],[pv].[ChildId] AS [ChildId],[pv].[ChildFirstName] AS [ChildFirstName],[pv].[ChildLastName] AS [ChildLastName],[pv].[ChildBirthDate] AS [ChildBirthDate],[pv].[ChildDisabilityType] AS [ChildDisabilityType],[pv].[Email] AS [Email],[m].[AccountId] AS [AccountId],[s].[CreatedBy] AS [CreatedBy],[s].[CreatedOn] AS [CreatedOn],[s].[ModifiedBy] AS [ModifiedBy],[s].[ModifiedOn] AS [ModifiedOn],[s].[StatusCode] AS [StatusCode] from (([Sessions] [s] left join [ParentViews] [pv] on([s].[CreatedBy] = [pv].[CreatedBy])) left join [Members] [m] on([s].[CreatedBy] = [m].[CreatedBy])) where [m].[AccountId] is not null');
GO

PRINT N'Missing schema objects were added to the existing database.';
GO
