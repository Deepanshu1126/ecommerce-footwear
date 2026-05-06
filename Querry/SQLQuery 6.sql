CREATE TABLE About
(
    AboutId INT IDENTITY(1,1) PRIMARY KEY,
    AboutName NVARCHAR(200) NOT NULL,
    AboutLogo NVARCHAR(500) NULL
)

select * from About

truncate table About