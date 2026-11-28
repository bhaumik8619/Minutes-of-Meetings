-- ============================================================
-- MOM_User Table & Stored Procedures for Login
-- Run this script in your MOM database (SSMS)
-- ============================================================

-- 1. Create MOM_User Table
-- ============================================================
CREATE TABLE MOM_User
(
    UserID    INT            IDENTITY(1,1) PRIMARY KEY,
    Username  NVARCHAR(50)   NOT NULL UNIQUE,
    Email     NVARCHAR(150)  NOT NULL UNIQUE, 
    Password  NVARCHAR(256)  NOT NULL, 
    MobileNo  NVARCHAR(15)   NULL,
    Address   NVARCHAR(250)  NULL,
    Created   DATETIME       NOT NULL DEFAULT GETDATE(),
    Modified  DATETIME       NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- 2. Seed a default admin user (change password before deploy!)
-- ============================================================
INSERT INTO MOM_User (Username, Email, Password, MobileNo, Address)
VALUES ('admin', 'admin@example.com', 'Admin@123', '1234567890', 'Admin Office');
GO

-- ============================================================
-- 3. PR_MOM_User_SelectForLogin
--    Returns 1 row when credentials match, 0 rows on failure.
-- ============================================================
CREATE PROCEDURE PR_MOM_User_SelectForLogin
    @Username NVARCHAR(50),
    @Password NVARCHAR(256)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        UserID,
        Username,
        Email,
        MobileNo,
        Address
    FROM MOM_User
    WHERE (Username = @Username OR Email = @Username)
      AND Password = @Password;
END
GO

-- ============================================================
-- 4. User Registration (New)
-- ============================================================
CREATE PROCEDURE PR_User_Register
    @UserName NVARCHAR(100),
    @Email    NVARCHAR(150),
    @Password NVARCHAR(100),
    @MobileNo NVARCHAR(15),
    @Address  NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO MOM_User (Username, Email, Password, MobileNo, Address, Created, Modified)
    VALUES (@UserName, @Email, @Password, @MobileNo, @Address, GETDATE(), GETDATE());
END
GO

-- ============================================================
-- 5. User Login (New)
-- ============================================================
CREATE PROCEDURE PR_User_Login
    @Email    NVARCHAR(150),
    @Password NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UserID, Username, Email, MobileNo, Address
    FROM MOM_User
    WHERE Email = @Email AND Password = @Password;
END
GO

-- ============================================================
-- 6. Select By Email (New)
-- ============================================================
CREATE PROCEDURE PR_User_SelectByEmail
    @Email NVARCHAR(150)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UserID, Username, Email, MobileNo, Address
    FROM MOM_User
    WHERE Email = @Email;
END
GO

-- ============================================================
-- (Optional) Additional User Management SPs
-- ============================================================

-- Insert a new user
CREATE PROCEDURE PR_MOM_User_Insert
    @Username NVARCHAR(50),
    @Email    NVARCHAR(150),
    @Password NVARCHAR(256),
    @MobileNo NVARCHAR(15),
    @Address  NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO MOM_User (Username, Email, Password, MobileNo, Address, Created, Modified)
    VALUES (@Username, @Email, @Password, @MobileNo, @Address, GETDATE(), GETDATE());
END
GO

-- Update user profile
CREATE PROCEDURE PR_MOM_User_Update
    @UserID   INT,
    @Username NVARCHAR(50),
    @Email    NVARCHAR(150),
    @Password NVARCHAR(256),
    @MobileNo NVARCHAR(15),
    @Address  NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE MOM_User
    SET
        Username = @Username,
        Email    = @Email,
        Password = @Password,
        MobileNo = @MobileNo,
        Address  = @Address,
        Modified = GETDATE()
    WHERE UserID = @UserID;
END
GO

-- Delete a user
CREATE PROCEDURE PR_MOM_User_Delete
    @UserID INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM MOM_User
    WHERE UserID = @UserID;
END
GO

-- Select all users (for admin panel use)
CREATE PROCEDURE PR_MOM_User_SelectAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        UserID,
        Username,
        Email,
        MobileNo,
        Address,
        Created,
        Modified
    FROM MOM_User
    ORDER BY Username;
END
GO

-- Select by Primary Key
CREATE PROCEDURE PR_MOM_User_SelectByPK
    @UserID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        UserID,
        Username,
        Email,
        MobileNo,
        Address
    FROM MOM_User
    WHERE UserID = @UserID;
END
GO
