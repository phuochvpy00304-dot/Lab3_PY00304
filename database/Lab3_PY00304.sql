-- =============================================
-- SQL Server Database - Lab3_PY00304
-- Normalized Database Schema (3NF)
-- =============================================

-- Create Database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'Lab3_PY00304')
BEGIN
    CREATE DATABASE Lab3_PY00304;
END
GO

USE Lab3_PY00304;
GO

-- =============================================
-- Drop existing tables (if any)
-- =============================================
IF OBJECT_ID('dbo.UserRoles', 'U') IS NOT NULL
    DROP TABLE dbo.UserRoles;
GO

IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL
    DROP TABLE dbo.Users;
GO

IF OBJECT_ID('dbo.Roles', 'U') IS NOT NULL
    DROP TABLE dbo.Roles;
GO

-- =============================================
-- Create Tables
-- =============================================

-- Table: Users
CREATE TABLE Users (
    username NVARCHAR(50) NOT NULL,
    password NVARCHAR(255) NOT NULL,
    enabled BIT NOT NULL DEFAULT 1,
    CONSTRAINT PK_Users PRIMARY KEY (username)
);
GO

-- Table: Roles
CREATE TABLE Roles (
    id NVARCHAR(50) NOT NULL,
    name NVARCHAR(100) NOT NULL,
    CONSTRAINT PK_Roles PRIMARY KEY (id),
    CONSTRAINT UQ_Roles_Name UNIQUE (name)
);
GO

-- Table: UserRoles (Junction Table - Many-to-Many)
CREATE TABLE UserRoles (
    id BIGINT IDENTITY(1,1) NOT NULL,
    username NVARCHAR(50) NOT NULL,
    role_id NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_UserRoles PRIMARY KEY (id),
    CONSTRAINT FK_UserRoles_Users FOREIGN KEY (username) 
        REFERENCES Users(username) ON DELETE CASCADE,
    CONSTRAINT FK_UserRoles_Roles FOREIGN KEY (role_id) 
        REFERENCES Roles(id) ON DELETE CASCADE,
    CONSTRAINT UQ_UserRoles_User_Role UNIQUE (username, role_id)
);
GO

-- =============================================
-- Create Indexes for Performance
-- =============================================
CREATE INDEX IX_UserRoles_Username ON UserRoles(username);
CREATE INDEX IX_UserRoles_RoleId ON UserRoles(role_id);
GO

-- =============================================
-- Insert Data - Roles
-- =============================================
INSERT INTO Roles (id, name) VALUES 
    ('ROLE_ADMIN', 'Administrator'),
    ('ROLE_USER', 'User'),
    ('ROLE_MANAGER', 'Manager'),
    ('ROLE_MODERATOR', 'Moderator'),
    ('ROLE_GUEST', 'Guest');
GO

-- =============================================
-- Insert Data - Users
-- =============================================
INSERT INTO Users (username, password, enabled) VALUES 
    -- Administrators
    ('admin', '{noop}123456', 1),
    ('superadmin', '{noop}admin123', 1),
    
    -- Managers
    ('manager1', '{noop}123456', 1),
    ('manager2', '{noop}123456', 1),
    
    -- Regular Users
    ('user1', '{noop}123456', 1),
    ('user2', '{noop}123456', 1),
    ('user3', '{noop}123456', 1),
    ('user4', '{noop}123456', 0),
    ('user5', '{noop}123456', 1),
    
    -- Moderators
    ('mod1', '{noop}123456', 1),
    ('mod2', '{noop}123456', 1),
    
    -- Guests
    ('guest', '{noop}123456', 1),
    ('guest2', '{noop}123456', 1),
    
    -- Test accounts
    ('testuser', '{noop}test123', 1),
    ('demouser', '{noop}demo123', 1);
GO

-- =============================================
-- Insert Data - UserRoles
-- =============================================
INSERT INTO UserRoles (username, role_id) VALUES 
    -- Administrators
    ('admin', 'ROLE_ADMIN'),
    ('admin', 'ROLE_USER'),
    ('superadmin', 'ROLE_ADMIN'),
    ('superadmin', 'ROLE_USER'),
    ('superadmin', 'ROLE_MANAGER'),
    
    -- Managers
    ('manager1', 'ROLE_MANAGER'),
    ('manager1', 'ROLE_USER'),
    ('manager2', 'ROLE_MANAGER'),
    ('manager2', 'ROLE_USER'),
    
    -- Regular Users
    ('user1', 'ROLE_USER'),
    ('user2', 'ROLE_USER'),
    ('user3', 'ROLE_USER'),
    ('user4', 'ROLE_USER'),
    ('user5', 'ROLE_USER'),
    
    -- Moderators
    ('mod1', 'ROLE_MODERATOR'),
    ('mod1', 'ROLE_USER'),
    ('mod2', 'ROLE_MODERATOR'),
    ('mod2', 'ROLE_USER'),
    
    -- Guests
    ('guest', 'ROLE_GUEST'),
    ('guest2', 'ROLE_GUEST'),
    
    -- Test accounts
    ('testuser', 'ROLE_USER'),
    ('demouser', 'ROLE_USER'),
    ('demouser', 'ROLE_MODERATOR');
GO

-- =============================================
-- Verification Queries
-- =============================================
PRINT '========================================';
PRINT 'Database Lab3_PY00304 created successfully!';
PRINT '========================================';
PRINT '';

-- Count summary
PRINT 'Total Users: ' + CAST((SELECT COUNT(*) FROM Users) AS NVARCHAR(10));
PRINT 'Total Roles: ' + CAST((SELECT COUNT(*) FROM Roles) AS NVARCHAR(10));
PRINT 'Total UserRoles: ' + CAST((SELECT COUNT(*) FROM UserRoles) AS NVARCHAR(10));
PRINT '';

-- Users by Role
PRINT '--- Users by Role ---';
SELECT 
    r.name AS RoleName,
    COUNT(ur.username) AS UserCount
FROM Roles r
LEFT JOIN UserRoles ur ON r.id = ur.role_id
GROUP BY r.name
ORDER BY UserCount DESC;
PRINT '';

-- All Users with their Roles
PRINT '--- All Users with Roles ---';
SELECT 
    u.username,
    CASE WHEN u.enabled = 1 THEN 'Active' ELSE 'Disabled' END AS Status,
    STRING_AGG(r.name, ', ') AS Roles
FROM Users u
LEFT JOIN UserRoles ur ON u.username = ur.username
LEFT JOIN Roles r ON ur.role_id = r.id
GROUP BY u.username, u.enabled
ORDER BY u.username;
GO

PRINT '';
PRINT '========================================';
PRINT 'Database ready to use!';
PRINT 'Connection: jdbc:sqlserver://localhost:1433;databaseName=Lab3_PY00304';
PRINT '========================================';
GO
