CREATE TABLE Banners (
    BannerId INT IDENTITY(1,1) PRIMARY KEY,
    BannerTitle NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX) NULL,
    BannerImage NVARCHAR(255) NOT NULL,
    RedirectUrl NVARCHAR(500) NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

select * from Banners

truncate table Banners