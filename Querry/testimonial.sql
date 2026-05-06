CREATE TABLE testimonial(
    TestimonialId INT IDENTITY(1,1) PRIMARY KEY,
    ClientName NVARCHAR(100) ,
    ClientImage NVARCHAR(255) , 
    Feedback NVARCHAR(MAX) ,
    DisplayOrder INT DEFAULT 0, 
    IsActive BIT DEFAULT 1, 
    CreatedDate DATETIME DEFAULT GETDATE()
);
truncate table testimonial
select * from testimonial