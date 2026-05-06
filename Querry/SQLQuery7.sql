CREATE TABLE inbanner
(
    BannerId INT IDENTITY(1,1) PRIMARY KEY,
    BannerTitle NVARCHAR(200) NOT NULL,
    BannerImage NVARCHAR(500) NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);

select * from inbanner

delete from inbanner where BannerId=4