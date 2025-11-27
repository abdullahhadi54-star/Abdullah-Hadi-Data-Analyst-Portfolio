DROP TABLE Customer_New;

CREATE TABLE Customer_New (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(50) DEFAULT 'Unknown',
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18)
);

INSERT INTO Customer_New (CustomerID, Name, City, Email, Age)
VALUES
(101, 'Abdullah Hadi', 'Karachi', 'abdullahhadi54@gmail.com', 25),
(103, 'Hur Ali', 'Lahore', 'hurali32@gmail.com', 27),
(105, 'Aimen Zehra', 'Quetta', 'aimenzehra1254@gmail.com', 29);

UPDATE Customer_New
SET City = 'Islamabad', Age = 28
WHERE CustomerID = 103;

INSERT INTO Customer_New (CustomerID, Name, City, Email, Age)
VALUES
(106, 'Ali Raza', 'Hyderabad', 'aliraza786@gmail.com', 26),
(107, 'Sara Khan', 'Peshawar', 'sarakhan34@gmail.com', 23);

UPDATE Customer_New
SET City = 'Multan', Age = 28
WHERE CustomerID = 106;

DELETE FROM Customer_New
WHERE CustomerID = 105;

INSERT INTO Customer_New (CustomerID, Name, City, Email, Age)
VALUES
(109, 'Fatima Noor', 'Karachi', 'fatima.noor@gmail.com', 22),
(110, 'Ali Raza', 'Hyderabad', 'ali.raza@gmail.com', 26),
(111, 'Sara Khan', 'Islamabad', 'sara.khan@gmail.com', 24);


ALTER TABLE Customer_New ADD IsDeleted BIT DEFAULT 0;

UPDATE Customer_New
SET IsDeleted = 1
WHERE CustomerID IN (106, 103);


Update customer_new
set Name = 'Aleena rae' , Age = 19
where customerID = 106

UPDATE Customer_New
SET City = 'Karachi'
WHERE CustomerID IN (106, 103, 110);




UPDATE Customer_New
SET 
    City = CASE 
               WHEN CustomerID = 109 THEN 'Faisalabad'
               WHEN CustomerID = 110 THEN 'Rawalpindi'
           END,
    Age = CASE
              WHEN CustomerID = 101 THEN 31
              WHEN CustomerID = 111 THEN 35
          END
WHERE CustomerID IN (109, 110, 101, 111);

UPDATE Customer_New
SET City = CASE 
              WHEN CustomerID = 101 THEN 'Multan'
              WHEN CustomerID = 111 THEN 'Gujranwala'
           END
WHERE CustomerID IN (101, 111);


select city from customer_new
where city = 'Karachi'

SELECT DISTINCT Name, Email
FROM Customer_New;

select name from customer_new
where Age <= 25;

select * from customer_new;


update customer_new
set Age = case
when customerID = 109 then 24
when customerID = 110 then 26
end
WHERE CustomerID IN (109, 110);

SELECT CustomerID, Name, Age
FROM Customer_New
WHERE CustomerID IN (109, 110)

select * from customer_new;

select city count from customer_new
group by city

