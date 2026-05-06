CREATE TABLE Blog (
    BlogID INT IDENTITY(1,1) PRIMARY KEY,       
    Title NVARCHAR(255) NOT NULL,                                   
    Content NVARCHAR(MAX) NOT NULL,             
    ImageUrl NVARCHAR(500),                      
    InnerImage1 NVARCHAR(500),                  
    InnerImage2 NVARCHAR(500),                   
    QuoteText NVARCHAR(MAX),                  
    QuoteAuthor NVARCHAR(100),                   
    Category NVARCHAR(100),                     
    Tags NVARCHAR(255),                          
    PublishedDate DATETIME DEFAULT GETDATE(),    
    CommentCount INT DEFAULT 0,                  
    Author NVARCHAR(100),                     
    AuthorBio NVARCHAR(MAX),                     
    AuthorImage NVARCHAR(500)                    
);
drop table Blog
truncate table Blog
select * from Blog
delete from Blog where BlogId=1002;
