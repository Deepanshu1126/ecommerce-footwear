CREATE TABLE Brand (
    BrandID INT IDENTITY(1,1) PRIMARY KEY,  
    BrandName NVARCHAR(100) NOT NULL,      
    BrandLogo NVARCHAR(255) NULL,           
    CreatedDate DATETIME DEFAULT GETDATE(),
	  
);
select * from brand
delete from Brand where BrandId=6;
drop table Brand
