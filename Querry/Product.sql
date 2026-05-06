CREATE TABLE Category (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(150) NOT NULL,
	CategoryImage NVARCHAR(255) NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE staticBanner (
    BannerID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(100) NOT NULL,
    Subtitle NVARCHAR(255),
    ImagePath NVARCHAR(255) NOT NULL,
    ButtonText NVARCHAR(50),
    ButtonLink NVARCHAR(255),
    CreatedDate DATETIME DEFAULT GETDATE()
);
select * from staticbanner

truncate table staticbanner

CREATE TABLE Stores (
    StoreId INT IDENTITY(1,1) PRIMARY KEY,
    CityName NVARCHAR(100) NOT NULL,
    ImageUrl NVARCHAR(500) ,
    CreatedDate DATETIME DEFAULT GETDATE()
);
select *from stores

drop table stores

CREATE TABLE Brandcat (
    BrandcatID INT IDENTITY(1,1) PRIMARY KEY,  
    BrandcatName NVARCHAR(100) NOT NULL,      
  
);
DBCC CHECKIDENT ('Category', RESEED, 0);


select * from Brandcat
truncate table Products
select * from Category
select * from sys.tables
Drop table Category

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT,
    ManufacturerID INT,
    ProductName NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX),
    OriginalPrice DECIMAL(10,2) NOT NULL,
    DiscountedPrice DECIMAL(10,2),
    Rating DECIMAL(2,1) DEFAULT 0,
    TotalReviews INT DEFAULT 0,
    IsNew BIT DEFAULT 0,
    IsOnSale BIT DEFAULT 0,
    StockQuantity INT DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID),
);

select *from Products

ALTER TABLE Products ADD ImageURL NVARCHAR(500);


CREATE TABLE ProductImages (
    ImageID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    ImageURL NVARCHAR(500) NOT NULL,
    IsPrimary BIT DEFAULT 0,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

select * from  ProductImages


-- 1. Child tables that reference Products
DELETE FROM OrderItems;      -- first remove orders referencing products
DELETE FROM Wishlist;        -- remove wishlist entries
DELETE FROM ProductImages;   -- remove product images

-- 2. Products table (after children cleared)
DELETE FROM Products
Delete from Brandcat
-- 3. Category table (after products cleared)
DELETE FROM Category;


