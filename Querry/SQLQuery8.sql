CREATE TABLE BlogPosts (
    BlogId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    ImageUrl NVARCHAR(300) NOT NULL,
    PostDate DATE NOT NULL,
    ShortDescription NVARCHAR(MAX) NULL, -- optional subtitle/summary
    RedirectUrl NVARCHAR(250) 
);

drop table BlogPosts
truncate table BlogPosts
select * from BlogPosts