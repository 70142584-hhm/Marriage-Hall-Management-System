CREATE DATABASE MarriageHallDB;
GO

USE MarriageHallDB;
GO


CREATE TABLE Customers
(
Customer_ID INT PRIMARY KEY,
Full_Name VARCHAR(100),
Phone VARCHAR(20),
Email VARCHAR(100),
Address VARCHAR(100)
);



CREATE TABLE Halls
(
Hall_ID INT PRIMARY KEY,
Hall_Name VARCHAR(100),
Capacity INT,
Location VARCHAR(100),
Rent DECIMAL(10,2)
);



CREATE TABLE Event_Bookings
(
Booking_ID INT PRIMARY KEY,
Customer_ID INT,
Hall_ID INT,
Event_Date DATE,
Event_Type VARCHAR(50),
Guest_Count INT,
Booking_Status VARCHAR(50),

FOREIGN KEY(Customer_ID)
REFERENCES Customers(Customer_ID),

FOREIGN KEY(Hall_ID)
REFERENCES Halls(Hall_ID)
);



CREATE TABLE Packages
(
Package_ID INT PRIMARY KEY,
Package_Name VARCHAR(100),
Description VARCHAR(200),
Price DECIMAL(10,2)
);



CREATE TABLE Booking_Packages
(
Booking_ID INT,
Package_ID INT,

PRIMARY KEY(Booking_ID,Package_ID),

FOREIGN KEY(Booking_ID)
REFERENCES Event_Bookings(Booking_ID),

FOREIGN KEY(Package_ID)
REFERENCES Packages(Package_ID)
);



CREATE TABLE Services
(
Service_ID INT PRIMARY KEY,
Service_Name VARCHAR(100),
Service_Type VARCHAR(100),
Cost DECIMAL(10,2)
);



CREATE TABLE Booking_Services
(
Booking_Service_ID INT PRIMARY KEY,
Booking_ID INT,
Service_ID INT,

FOREIGN KEY(Booking_ID)
REFERENCES Event_Bookings(Booking_ID),

FOREIGN KEY(Service_ID)
REFERENCES Services(Service_ID)
);



CREATE TABLE Employees
(
Employee_ID INT PRIMARY KEY,
Employee_Name VARCHAR(100),
Role VARCHAR(50),
Contact VARCHAR(20)
);



CREATE TABLE Payments
(
Payment_ID INT PRIMARY KEY,
Booking_ID INT,
Amount DECIMAL(10,2),
Payment_Date DATE,
Payment_Method VARCHAR(50),

FOREIGN KEY(Booking_ID)
REFERENCES Event_Bookings(Booking_ID)
);



CREATE TABLE Feedback
(
Feedback_ID INT PRIMARY KEY,
Customer_ID INT,
Booking_ID INT,
Rating INT,
Comments VARCHAR(200),

FOREIGN KEY(Customer_ID)
REFERENCES Customers(Customer_ID),

FOREIGN KEY(Booking_ID)
REFERENCES Event_Bookings(Booking_ID)
);



INSERT INTO Customers VALUES
(1,'Ali Khan','03001234567','ali@gmail.com','Lahore'),
(2,'Ahmed Raza','03007654321','ahmed@gmail.com','Kasur');


INSERT INTO Halls VALUES
(1,'Royal Palace Hall',500,'Lahore',150000),
(2,'Grand Wedding Hall',800,'Lahore',250000);


INSERT INTO Packages VALUES
(1,'Gold Package','Food and Decoration',70000),
(2,'Premium Package','Luxury Wedding Package',150000);


INSERT INTO Services VALUES
(1,'Catering','Food',80000),
(2,'Decoration','Event Decor',50000),
(3,'Photography','Media',40000);


INSERT INTO Employees VALUES
(1,'Usman','Manager','03001111111'),
(2,'Bilal','Staff','03002222222');


INSERT INTO Event_Bookings VALUES
(1,1,1,'2026-08-10','Wedding',400,'Confirmed');


INSERT INTO Booking_Packages VALUES
(1,1);


INSERT INTO Booking_Services VALUES
(1,1,1);


INSERT INTO Payments VALUES
(1,1,300000,'2026-08-01','Cash');


INSERT INTO Feedback VALUES
(1,1,1,5,'Excellent service');



-- FEATURE 1 ADD CUSTOMER

INSERT INTO Customers VALUES
(3,'Usman Ali','03005555555','usman@gmail.com','Islamabad');



-- FEATURE 2 ADD HALL

INSERT INTO Halls VALUES
(3,'Pearl Hall',600,'Islamabad',180000);



-- FEATURE 3 CREATE BOOKING

INSERT INTO Event_Bookings VALUES
(2,2,2,'2026-09-15','Engagement',300,'Pending');



-- FEATURE 4 SEARCH HALL

SELECT *
FROM Halls
WHERE Capacity > 500;



-- FEATURE 5 ADD PACKAGE

INSERT INTO Packages VALUES
(3,'Diamond Package','VIP Event',200000);



-- FEATURE 6 ASSIGN SERVICE

INSERT INTO Booking_Services VALUES
(2,2,2);



-- FEATURE 7 UPDATE BOOKING

UPDATE Event_Bookings
SET Booking_Status='Completed'
WHERE Booking_ID=1;



-- FEATURE 8 JOIN REPORT

SELECT

Customers.Full_Name,
Halls.Hall_Name,
Event_Bookings.Event_Date,
Event_Bookings.Event_Type

FROM Customers

JOIN Event_Bookings
ON Customers.Customer_ID=Event_Bookings.Customer_ID

JOIN Halls
ON Halls.Hall_ID=Event_Bookings.Hall_ID;



-- FEATURE 9 REVENUE

SELECT SUM(Amount)
AS Total_Revenue

FROM Payments;



-- FEATURE 10 DELETE CANCELLED

DELETE FROM Event_Bookings

WHERE Booking_Status='Cancelled';



-- DCL

CREATE LOGIN HallUser
WITH PASSWORD='Hall@12345';


CREATE USER HallUser
FOR LOGIN HallUser;


GRANT SELECT,INSERT
ON Customers
TO HallUser;


REVOKE INSERT
ON Customers
FROM HallUser;