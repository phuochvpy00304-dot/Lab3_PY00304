-- =============================================
-- Update Passwords with {noop} prefix
-- =============================================

USE Lab3_PY00304;
GO

-- Update all passwords to add {noop} prefix
UPDATE Users SET password = '{noop}123456' WHERE username IN ('admin', 'manager1', 'manager2', 'user1', 'user2', 'user3', 'user4', 'user5', 'mod1', 'mod2', 'guest', 'guest2');
UPDATE Users SET password = '{noop}admin123' WHERE username = 'superadmin';
UPDATE Users SET password = '{noop}test123' WHERE username = 'testuser';
UPDATE Users SET password = '{noop}demo123' WHERE username = 'demouser';
GO

PRINT 'Passwords updated successfully!';
SELECT username, password, enabled FROM Users;
GO
