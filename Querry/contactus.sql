CREATE TABLE ContactMessages (
    MessageID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL,
    Email NVARCHAR(200) NOT NULL,
    Subject NVARCHAR(255) NULL,
    Message NVARCHAR(MAX) NOT NULL,
    SubmittedDate DATETIME DEFAULT GETDATE()
);

select * from ContactMessages