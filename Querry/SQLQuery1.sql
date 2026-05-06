

CREATE TABLE Users (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Password VARCHAR(255) NOT NULL,
    ConfirmPassword VARCHAR(255) NOT NULL, 
    Birthdate DATE NULL, 
    IsVerified BIT NULL DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE()
);

drop table Users

select *from users
