CREATE TABLE Sliders (
    SliderId INT IDENTITY(1,1) PRIMARY KEY,
    PromoTitle NVARCHAR(255),      
    MainTitle NVARCHAR(255),     
    SubTitle NVARCHAR(255),        
    ImagePath NVARCHAR(255),       
    RedirectUrl NVARCHAR(255),    
    CssClass NVARCHAR(100),         
    CreatedAt DATETIME DEFAULT GETDATE()
);
truncate table sliders
select * from Sliders