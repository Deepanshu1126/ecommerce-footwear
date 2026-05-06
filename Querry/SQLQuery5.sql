CREATE TABLE Team
(
    TeamId INT IDENTITY(1,1) PRIMARY KEY,
    ImageUrl NVARCHAR(255) NOT NULL,
    MainTitle NVARCHAR(150) NULL,
    SubTitle NVARCHAR(250) NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);
ALTER TABLE Team ADD
    Facebook NVARCHAR(255) NULL,
    Twitter NVARCHAR(255) NULL,
    GooglePlus NVARCHAR(255) NULL;

	truncate table Team
select * from Team
