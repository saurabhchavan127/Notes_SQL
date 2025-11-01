---------Day 1___________________________________________________________________________________________
CREATE DATABASE Coachx_Training;
----------------------------------------------------------------------------------------------------------
CREATE TABLE  CUSTOMERS_INFO
(
CUSTOMER_ID INT,
CUSTOMER_NAME CHAR(30),
CONTACT_NUMBER BIGINT,
CITY CHAR(50),
COUNTRY CHAR(100)
);

------------------------------------------------------------------------------------------------------------------
SELECT * FROM CUSTOMERS_INFO;

SELECT CUSTOMER_NAME,COUNTRY FROM CUSTOMERS_INFO;


-------------------------------------------------------------------------------------------------------------

INSERT INTO CUSTOMERS_INFO VALUES
(101,'RAM',8087936607,'PUNE','INDIA'),
(102,'KAM',8087936608,'PUNE','INDIA'),
(103,'SAM',8087936609,'PUNE','INDIA'),
(104,'JAM',8087936610,'PUNE','INDIA'),
(105,'PAM',8087936611,'PUNE','INDIA')
;

SELECT * FROM CUSTOMERS_INFO;

----------------------------------------------------------------------------------------------------------------------------
-----------------------------------Day 2______________________________________________________________
_____________________________________________________________________________________________________________________

SELECT CUSTOMER_NAME,CITY FROM CUSTOMERS_INFO;

SELECT * From [dbo].[Orders]
SELECT * FROM [dbo].[People]
SELECT * FROM [dbo].[Returns]


ALTER TABLE ORDERS
ADD EMAIL_ID VARCHAR(100);-------SINGLE INSERTION

SELECT * FROM ORDERS

------------------------------------------------------------------------------------------------------------------------
ALTER TABLE ORDERS
ADD STATES INT, EMAIL VARCHAR(100) ---MUTIPLE INSERTION

SELECT * FROM ORDERS

------------------------------------------------------------------------------------------------------------------------
ALTER TABLE ORDERS
DROP STATES

SELECT * FROM ORDERS

ALTER TABLE [dbo].[CUSTOMERS_INFO]
ALTER COLUMN COUNTRY VARCHAR(100)

SELECT * FROM [dbo].[CUSTOMERS_INFO]
________________________________________________________________________________________________________________________
Exec sp_rename '[dbo].[CUSTOMERS_INFO]','Customer_kA_Details';

SELECT * FROM Customer_kA_Details

-----------------------------------------------------------------------------------------------------------------------
Exec sp_rename 'Customer_kA_Details.CONTACT_NUMBER','CONTACT';

SELECT * FROM Customer_kA_Details

_______________________________________________________________________________________________________________-__

SELECT * FROM [dbo].[Orders]
WHERE STATE ='CALIFORNIA';

________________________________________________________________________________________________________________

SELECT [ORDER ID],[SHIP DATE] FROM [dbo].[Orders]
WHERE STATE ='CALIFORNIA';-------------EQUAL TO

_________________________________________________________________________________________________________________

SELECT [ORDER ID],[SHIP DATE],STATE FROM [dbo].[Orders]
WHERE STATE <>'CALIFORNIA';-------NOT EQUAL TO

_______________________________________________________________________________________________________________

SELECT [ORDER ID],[SHIP DATE],STATE FROM [dbo].[Orders]
WHERE STATE !='CALIFORNIA';------ NOT EQUAL TO

--------------------------------------------------------------------------------------------------------------
SELECT [ORDER ID],[SHIP DATE],STATE FROM [dbo].[Orders]
WHERE [SHIP MODE]= 'SAME DAY' AND [ORDER DATE]>'2015-10-10'; ---------GREATER THEN

________________________________________________________________________________________________________________

SELECT [ORDER ID],[SHIP DATE],STATE FROM [dbo].[Orders]
WHERE [SHIP MODE]= 'SAME DAY' AND [ORDER DATE]<'2015-10-10'; ----------LESSER THEN
_________________________________________________________________________________________________________________________

SELECT CITY, REGION,SALES FROM [dbo].[Orders]
WHERE SALES BETWEEN 500 AND 2000
---------------------------------------------------------------------------------------------------------

SELECT CITY, REGION,SALES FROM [dbo].[Orders]
WHERE SALES NOT BETWEEN 500 AND 2000
-------------------------------------------------------------------------------------------------------
SELECT CITY, REGION,SALES FROM [dbo].[Orders]
WHERE CITY IN ('CHICAGO','NEW YORK', 'COLUMBUS')

SELECT * FROM ORDERS
--------------------------------------------------------------------------------------------------------------------------
SELECT CITY, REGION,SALES FROM [dbo].[Orders]
WHERE CITY NOT IN ('CHICAGO','NEW YORK', 'COLUMBUS')
-----------------------------------------------------------------DAY 3--------------------------------------------------------
use Coachx_Training;

SELECT * FROM ORDERS
-----------------------------------------------------------------------------------------------------
SELECT [ORDER ID],Category,[Product Name] FROM ORDERS
WHERE [Product Name]LIKE '%BOOKCASE';

SELECT [ORDER ID],Category,[Product Name] FROM ORDERS
WHERE [Product Name]LIKE 'BOOKCASE%';

SELECT [ORDER ID],Category,[Product Name] FROM ORDERS
WHERE [Product Name]LIKE '%ANGLE%';

SELECT [ORDER ID],Category,[Sub-Category] FROM ORDERS
WHERE [Sub-Category] LIKE '___P%';

SELECT [ORDER ID],Category,[Sub-Category] FROM ORDERS
WHERE [Sub-Category] LIKE '___p%';

SELECT [ORDER ID],Category,[Sub-Category] FROM ORDERS
WHERE [Sub-Category] LIKE '%F___';

---------------------------------------------------------------------------------------

SELECT * FROM Customer_Details

DELETE FROM Customer_kA_Details
WHERE CITY= 'UDUPI';

INSERT INTO Customer_Details VALUES
(101,'RAM',8087936607,'PUNE','INDIA'),
(102,'KAM',8087936608,'PUNE','INDIA'),
(103,'SAM',8087936609,'PUNE','INDIA'),
(104,'JAM',8087936610,'PUNE','INDIA'),
(105,'PAM',8087936611,'PUNE','INDIA')
;

-------------------------------------------------------------

DROP TABLE Customer_kA_Details

-------------------------------------------------------------

SELECT *FROM People

TRUNCATE TABLE PEOPLE

--------

DELETE FROM Customer_details

---------------------------------------------------------------------------------------------------------

CREATE TABLE MEMBERS
(
MEMDERS_ID INT PRIMARY KEY,-----------NOT NULL, UNIQUE
NAMES VARCHAR(100) NOT NULL,
CITY CHAR(50),
EMAIL_ID VARCHAR(90) UNIQUE
);

---------------------------------------------------------------------------------------
CREATE TABLE BOOKS
(
BOOK_ID INT,
TITLE CHAR(150),
AUTHOR_ID CHAR(30),
MEMBER_ID INT FOREIGN KEY REFERENCES MEMBERS,
PUBLISED DATE,
DUE_DATE DATE
);
---------------------------------------------------------------------------------------

SELECT * FROM BOOKS------FOREIGE TABLE
SELECT * FROM MEMBERS------PRE

-------------------------------------------DAY 4-----------------------------------------------------------------------
USE Coachx_Training;

(
Create table table_name
emp_id int PRIMARY KEY(EMP_ID,CITY)
city in
salary money
)
------------------------------------------------------------------------
INSERT INTO MEMBERS VALUES
(1,'ALICE','MUMBAI','ALICE@INFOSYS.COM'),
(2,'BOB','PUNE','BOB@TCS.COM'),
(3,'JAM','DELHI','JAM@INFO.COM'),--------------
(4,'TIM','GOA','TIM@TECHM.COM'),
(5,'JACK','SATARA','JACK@KITKAT.COM'),------------NDE
(6,'BETH','MUMBAI','BETH@SYSTEM.COM')
;
--------------------------------------------------
INSERT INTO BOOKS VALUES
(101, 'The Alchemist', 'Paulo Coelho', 1, '2010-10-10', '2012-10-20'),
(102, 'Inferno', 'Dab Brown', 2, '2011-12-10', '2013-10-20'),
(103, 'Zero to One', 'Peter', NULL, '2012-01-10', NULL),--------------------NO MEMBER
(104, 'Atomic', 'James Clear', 4, '2009-09-11', '2013-10-18'),
(105, 'Power BI Cookbook', 'Tara Westover', 6, '2025-04-09', '2015-01-20'),
(106, 'Invisible Man', 'Ralph Ellison', NULL, '2021-11-12', NULL);-------------------NO MENMDER
;
----------------------------------------------------------------------------------------------------------

SELECT * FROM BOOKS BK-----LEFT TABLE,ALIASES
INNER JOIN
MEMBERS MK-----RIGHT TABLE,ALIASES
ON
BK.MEMBER_ID=MK.MEMDERS_ID
;
-----------------------------------------------------------------------------------------------------------
2
SELECT bk.MEMBER_ID,BK.AUTHOR_ID,mk.EMAIL_ID,MK.NAMES  FROM BOOKS BK-----LEFT TABLE,ALIASES
INNER JOIN
MEMBERS MK-----RIGHT TABLE,ALIASES
ON
BK.MEMBER_ID=MK.MEMDERS_ID
;

SELECT* FROM BOOKS;
SELECT* FROM MEMBERS;

---------------------------------------------------------------------------------------------------------------
------2.LEFT JOINS
--------------ALL BOOKS MEMEBERS IF BORROWED------------------------
SELECT BK.BOOK_ID,BK.TITLE,BK.TITLE , MB.MEMDERS_ID, MB.NAMES, FROM BOOKS BK
LEFT JOIN
MEMBERS MB
ON
BK.MEMBER_ID=MB.MEMDERS_ID
;

-----------RIGHT JOIN--- (ALL MEMNERS, BOOKS OF BORROWED)

SELECT BK. BOOK_ID,BK.TITLE,MB.MEMDERS_ID, MB.EMAIL_ID FROM BOOKS BK
RIGHT JOIN
MEMBERS MB
ON
BK.MEMBER_ID=MB.MEMDERS_ID
;

------FULL JOIN 
SELECT * FROM BOOKS BK
FULL JOIN
MEMBERS MD
ON
BK.MEMBER_ID=MD.MEMDERS_ID
;
---------------------------------------------------------------------------------------------------------------
-----------------------------CROSS JOINS-----------------------------------------------------------------

SELECT *FROM BOOKS BK
CROSS JOIN
MEMBERS MD
;
---------------------Revision------------------------------------------------------------------
 use Coachx_Training;

 Create table Patients---------------------Patients
 (Patients_id int primary key,
 First_name Varchar(50),
 Last_Name Varchar(50),
 Date_of_Birth Date,
 Phone_Number Bigint,
 Loctions Varchar(100),
 Insurance_ID Int,
 Ragistional_Date date
 );
 -----------------------------------------------------------
 Create table Doctors----------------------Doctor
 ( Doctors_id int primary key,
 First_name Varchar(50) unique,
 Last_name varchar(50),
 Speciality Varchar(100),
 City Char(20),
 Year_Exp int,
 Gender Char(1)
 )
 ;
 ------------------------------------------------------------
 Create Table Appointment-------------------------Appointment
 (App_id Int Primary key,
 Patients_id int Foreign key references Patients,
 Doctor_id int references Doctors,
 App_Date Date,
 App_Type Varchar(50),
 App_Status Varchar(100),
 Billing_Amount decimal(8,2)
 )
 ;




 Select * from Patients
 Select * from Doctors
 Select * from Appointment
 ----------------------------------------------------------------------
 Insert into Patients values
 (1,'JOHN', 'SMITH', '1975-05-15', 8000800088, 'NEW YORK', 1001,'2025-08-16'),
 (2,'TOM', 'JMITH', '1985-06-19', 8000800087, 'PUNE', 1002,'2025-08-11'),
 (3,'ROM', 'AMITH', '1979-10-15', 8000800089, 'MUMBAI', 1003,'2025-08-12'),
 (4,'JOM', 'TMITH', '1976-09-18', 8000800079, 'UDUPI', 1004,'2025-08-19'),
 (5,'COM', 'PMITH', '1999-08-28', 8000800050, 'MANGLORE', 1005,'2025-08-01'),
 (6,'DOM', 'OMITH', '1993-05-30', 8000800090, 'BANGLORE', 1006,'2025-08-05'),
 (7,'POM', 'RMITH', '1978-07-01', 8000800050, 'JAMNAGAR', 1007,'2025-08-08'),
 (8,'LOM', 'FMITH', '1998-06-04', 8000800456, 'DEHLI', 1008,'2025-08-07'),
 (9,'AOM', 'LMITH', '1979-11-19', 8000800789, 'CAHNDIGHAD', 1009,'2025-08-13'),
 (10,'GOM', 'RMITH', '1954-12-03', 8000800987, 'SATATRA', 1010,'2025-08-14')
 ;

 INSERT INTO Doctors VALUES
(1, 'ROSHAN', 'POOJARI', 'Cardiologist', 'NEW_YORK', 10, 'M'),
(2, 'SAJEENA', 'POOJARI', 'Pediatrician', 'UDUPI', 9, 'F'),
(3, 'UDAY', 'POOJARI', 'Gynecologist', 'PUNE', 2, 'M'),
(4, 'RAVI', 'POOJARI', 'Dermatologist', 'MANGLORE', 3, 'M'),
(5, 'KRISHVI', 'POOJARI', 'Orthopedic Surgeon', 'JAPAN', 15, 'F');
;

INSERT INTO Appointment VALUES
(201,1,2,'2025-08-08','Check-up','Done',1500.00),
(202,2,1,'2025-09-10','Follow_up','not-completed',500.00),
(203,3,2,'2025-10-01','Emergancy','Done',1600.00),
(204,4,5,'2025-02-09','Follow-up','Done',1550.00),
(205,5,4,'2025-03-11','Check-up','not-completed',1750.00),
(206,6,2,'2025-06-12','Check-up','not-completed',2000.00),
(207,7,3,'2025-07-15','Check-up','Done',1890.00)
;
-------------Inner Join Connecting 3 tables (to fetch only common data between 3 tbs)
SELECT APP.App_Date AS APPOINTMENT_DATE ,PTS.First_name AS PATIENTS_NAME,DCT.Doctors_id,DCT.Speciality FROM Appointment AS APP
INNER JOIN
Patients AS PTS
ON
APP.Patients_id = PTS. Patients_id
INNER JOIN
DOCTORS AS DCT
ON
PTS.DOCTORS_ID = DCT.Doctors_id
;

-------------------------------------------------------------------
Alter table PATIENTS
ADD DOCTORS_ID inT;

-------------------lEFT JOINS-------------------------------

SELECT APP.App_Date AS APPOINTMENT_DATE ,PT.First_name AS PATIENTS_NAME,DCT.Doctors_id,DCT.Speciality FROM Appointment AS APP
LEFT JOIN
Patients AS PT
ON
APP.Patients_id = PT. Patients_id
INNER JOIN
DOCTORS AS DCT
ON
PT.DOCTORS_ID = DCT.Doctors_id
;

-----------------------RIGHT JOINS---------------

SELECT APP.App_Date AS APPOINTMENT_DATE ,PT.First_name AS PATIENTS_NAME,DCT.Doctors_id,DCT.Speciality FROM Appointment AS APP
RIGHT JOIN
Patients AS PT
ON
APP.Patients_id = PT. Patients_id
INNER JOIN
DOCTORS AS DCT
ON
PT.DOCTORS_ID = DCT.Doctors_id
;
------------------------------------------------------------

 Select * from Patients
 Select * from Doctors
 Select * from Appointment

-----SYNTAX CONCAT( COLUMN NAME1,'',COLUMN_NAME2)

 SELECT 
 CONCAT(FIRST_NAME,' ',lAST_NAME) AS FULL_NAME 
 FROM Patients;------------------------------------------CONCAT----

 ------SYNTAX UPPER/LOWER/lEFT/RIGHT/LEN/TRIM COULUM NAME 
 SELECT UPPER(FIRST_NAME) AS UPPER_FIRST_NAME
 FROM Patients;-----------------------------------------------UPPER

 SELECT lOWER(FIRST_NAME) AS LOWER_FIRST_NAME
 FROM Patients;-----------------------------------------LOWER

 SELECT LEFT(Phone_Number,4)AS AREA_CODE
 FROM Patients;---------------------------------left

  SELECT right(Phone_Number,4)AS AREA_CODE
 FROM Patients;---------------------------------right

 SELECT len(Loctions)AS area
 FROM Patients;---------------------------------left

  SELECT TRIM(loctions) as Trim_loction
 FROM Patients;---------------------------------left
 ---------------------------------------------------Day 5--------------------------------------------------------
Use Coachx_Training;
--------------------------------

SELECT * FROM Orders;
--------------------------------
-----SCENARIO :BASIC BUSINESS METRICS-------------------
----Performance Indicators, Order Volume, Customer Base, Revenue, Profitability

SELECT SUM(SALES) AS TOTAL_SALES,
COUNT(*) AS TOTAL_ORDER,
COUNT(DISTINCT [Product ID]) AS UNIQUE_PRODUCT,
SUM (PROFIT) AS TOTAL_PROFIT,
AVG (SALES) AS AVERGAGE_ORDER_VALUE,
MAX (SALES) AS lARGER_SALES
FROM Orders
WHERE Category = 'OFFICE SUPPLIES'
;

SELECT DISTINCT Segment, Category FROM Orders;

----scenario 1	; TOTAL SALES BY CATEGORY

SELECT Category,
SUM(SALES) AS TOTAL_SALES,
COUNT(*) AS ORDER_COUNT,
AVG (PROFIT) AS AVG_PROFIT
FROM Orders
GROUP BY Category
;


----SCENARIO 2 CUSTOMER COUNT BY REGION AND SEGMENT----
SELECT Region, Segment,
COUNT(DISTINCT [CUSTOMER ID] ) AS CUSTOMER_COUNT,
SUM(SALES) AS TOTAL_SALES,
AVG(SALES) AS ORDER_VALUE
FROM Orders
GROUP BY REGION, SEGMENT
ORDER BY REGION, SEGMENT
;

-----SCENARIO 3 MONTHLY PERFORMACE ANALYSIS---
SELECT YEAR([ORDER DATE]) AS YEAR,
MONTH([ORDER DATE]) AS MONTH,
COUNT(*) AS ORDERS,
SUM (SALES) AS MONTHLY_SALES,
CEILING (SUM(PROFIT)) AS MONTHLY_PROFIT,
FLOOR (SUM(PROFIT)) AS MONTHLY_PROFIT,
ROUND (SUM(PROFIT),2) AS MONTHLY_PROFIT
FROM Orders
GROUP BY YEAR([ORDER DATE]),MONTH([ORDER DATE])
ORDER BY YEAR  ,MONTH DESC
;
----------------------hAVING-----------------------
SELECT YEAR([ORDER DATE]) AS YEAR,
MONTH([ORDER DATE]) AS MONTH,
COUNT(*) AS ORDERS,
SUM (SALES) AS MONTHLY_SALES,
CEILING (SUM(PROFIT)) AS MONTHLY_PROFIT,
FLOOR (SUM(PROFIT)) AS MONTHLY_PROFIT,
ROUND (SUM(PROFIT),2) AS MONTHLY_PROFIT
FROM Orders
GROUP BY YEAR([ORDER DATE]),MONTH([ORDER DATE])
HAVING SUM(SALES)>500
;
-------------------------------------------------
-----SCENARIO;-PRODUCT CATEGORIES WITH HIGN ORDER VALUE--

SELECT
Category,
COUNT(*) AS ORDER_COUNT,
AVG (PROFIT) AS AVG_PROFIT,
SUM (SALES) AS TOTAL_SALES
FROM Orders

GROUP BY Category

HAVING COUNT(*)> 5000
ORDER BY ORDER_COUNT DESC
;
---------------------------------------------DCL
GRANT SELECT,UPDATE ON EMPLOYEE TO ROSHAN.06

REVOKE SELECT,UPDATE ON EMPLOYEE TO ROSHAN.06

--ROLES-- FRESHER--SELECT,VIEW--
----LATERAL---FULL ACCESS---DELETE, DROP---
----ADMIN---FULL ACCESS---
----------------------------------------------TCL'
USE Coachx_Training;
CREATE TABLE BANK_ACCOUNT
(ACCOUNT_ID INT PRIMARY KEY,
CUSTOMER_NAME VARCHAR(50),
ACCOUNT_TYPE VARCHAR(50),
BALANCE DECIMAL(10,2),
OPENNING_DATE DATE,
BRANCH_NAME VARCHAR(50),
PHONE BIGINT,
CITY VARCHAR(50),
LAST_TRANSACTION_DATE DATE,
MONTHLY_FEE DECIMAL
)

----------------------------
SELECT * FROM BANK_ACCOUNT;

INSERT INTO BANK_ACCOUNT VALUES

(1, 'Amit Sharma', 'Savings', 25000.50, '2020-03-15', 'Mumbai Central', 9876543210, 'Mumbai', '2025-08-01', 150.00),
(2, 'Priya Mehta', 'Current', 78000.00, '2019-07-20', 'Delhi Main', 9123456780, 'Delhi', '2025-07-28', 200.00),
(3, 'Rohit Verma', 'Savings', 4500.75, '2021-01-10', 'Pune Camp', 9988776655, 'Pune', '2025-08-05', 100.00),
(4, 'Sneha Iyer', 'Fixed Deposit', 120000.00, '2022-11-01', 'Chennai South', 9012345678, 'Chennai', '2025-07-15', 0.00),
(5, 'Manoj Gupta', 'Savings', 890.00, '2023-02-05', 'Kolkata Central', 9345678901, 'Kolkata', '2025-08-02', 50.00),
(6, 'Anita Desai', 'Current', 52000.20, '2020-05-18', 'Bangalore East', 9456123789, 'Bangalore', '2025-07-29', 200.00),
(7, 'Suresh Reddy', 'Savings', 17500.00, '2018-08-09', 'Hyderabad Main', 9765432109, 'Hyderabad', '2025-08-03', 120.00),
(8, 'Neha Kapoor', 'Savings', 99999.99, '2021-12-25', 'Delhi Main', 9234567812, 'Delhi', '2025-07-30', 150.00),
(9, 'Vikram Joshi', 'Fixed Deposit', 305000.00, '2019-09-17', 'Mumbai Central', 9876123450, 'Mumbai', '2025-07-20', 0.00),
(10, 'Kiran Patil', 'Current', 46800.00, '2020-10-12', 'Pune Camp', 9321789056, 'Pune', '2025-08-04', 250.00),
(11, 'Ritu Singh', 'Savings', 23000.55, '2022-06-21', 'Lucknow Branch', 9192837465, 'Lucknow', '2025-08-01', 100.00),
(12, 'Arjun Nair', 'Savings', 112500.75, '2017-04-10', 'Chennai South', 9812345670, 'Chennai', '2025-07-25', 120.00),
(13, 'Meera Kulkarni', 'Savings', 3400.00, '2023-01-05', 'Bangalore East', 9223344556, 'Bangalore', '2025-08-02', 80.00),
(14, 'Rajesh Malhotra', 'Current', 65900.00, '2020-08-14', 'Delhi Main', 9345671289, 'Delhi', '2025-07-31', 220.00),
(15, 'Pooja Chawla', 'Savings', 750.00, '2023-05-01', 'Kolkata Central', 9786512340, 'Kolkata', '2025-08-06', 50.00);

----------------
SELECT * FROM BANK_ACCOUNT;
---------------
-----DATE FUNCTIONS
-----

--SELECT CUSTOMER_NAME,OPENNING_DATE
--DATEDIFF (DAY,OPENNING_DATE,GETDATE()) AS DAYS_WITH_BANK
--FROM BANK_ACCOUNT;
--1ST SCENARIO
SELECT BA.CUSTOMER_NAME,BA.OPENNING_DATE,  
DATEDIFF(DAY,OPENNING_DATE,GETDATE()) AS DAYS_WITH_BANK
FROM BANK_ACCOUNT BA
--------------------------------------------------------------------------------
---2ND SCENARIO
--ACCOUNTS OPEN  THIS YEAR

SELECT CUSTOMER_NAME,OPENNING_DATE FROM BANK_ACCOUNT
WHERE YEAR(OPENNING_DATE)= 2020;
------
SELECT CUSTOMER_NAME,OPENNING_DATE FROM BANK_ACCOUNT
WHERE YEAR(OPENNING_DATE) IN(2020,2021);  ---- MULTIPLE YAER USING "IN"
---------------------------------------------------------------------------------
---3RD SCENARIO
---CUSTOMER WHO DIDN'T USE ACCOUNT RECENTLY

SELECT CUSTOMER_NAME,LAST_TRANSACTION_DATE FROM BANK_ACCOUNT
WHERE DATEDIFF(DAY,LAST_TRANSACTION_DATE,GETDATE())>30
-----
SELECT  CUSTOMER_NAME, OPENNING_DATE, lAST_TRANSACTION_DATE,DATEDIFF(DAY,lAST_TRANSACTION_DATE,GETDATE()) AS DAY_SINCE_LAST_USE
FROM BANK_ACCOUNT
WHERE DATEDIFF(DAY,lAST_TRANSACTION_DATE,GETDATE())> 10
ORDER BY DAY_SINCE_LAST_USE
----------------------------------------------------------------------------------
---4TH SCENARIO
---CREATE BANK SUMMARY VIEW

CREATE VIEW SUMMARY_VIEW
AS
SELECT BRANCH_NAME,
COUNT (*) AS TOTAL_TRANSACTION,
AVG(BALANCE) AS AVG_BALANCE,
SUM(BALANCE) AS TOTAL_DEPOSITS
FROM BANK_ACCOUNT
GROUP BY BRANCH_NAME

SELECT * FROM [dbo].[SUMMARY_VIEW]

SELECT * FROM BANK_ACCOUNT;
------------------------------------------------------------------------------------
---CREATE A GENERAL/NON CONFIDENTIAL VIEW

CREATE VIEW GENERAL_ACCOUNT_VIEW
AS
SELECT 
    ACCOUNT_ID,
    ACCOUNT_TYPE,
    BRANCH_NAME,
    CITY
FROM BANK_ACCOUNT
WHERE CITY = 'MUMBAI';

SELECT * FROM[dbo].[GENERAL_ACCOUNT_VIEW]

-------------------------------------------------------------------------------------
-- Create a general / non-confidential view
CREATE VIEW GENERAL_ACCOUNT_VIEW2
AS
SELECT 
    ACCOUNT_TYPE,
    BRANCH_NAME,
    CITY,
    COUNT(*) AS TOTAL_ACCOUNTS
FROM BANK_ACCOUNT
GROUP BY ACCOUNT_TYPE, BRANCH_NAME, CITY;

-- Query the view
SELECT * 
FROM dbo.GENERAL_ACCOUNT_VIEW2;
--------------------------------------------------------------------------
DROP VIEW SUMMARY_VIEW
---------FOR JOIN--------WILL CREATE 2ND TABLE----------------------------

CREATE TABLE BRANCH
(BRANCH_NAME VARCHAR(50),
CITY VARCHAR(50),
MANAGER CHAR(50)
)
-----------------------------------------------------------------
SELECT * FROM BRANCH
--------------------------------------------------------------

INSERT INTO BRANCH VALUES
('Mumbai Central', 'Mumbai', 'Rakesh Nair'),
('Delhi Main', 'Delhi', 'Anil Kapoor'),
('Pune Camp', 'Pune', 'Sandeep Patil'),
('Chennai South', 'Chennai', 'Lakshmi Iyer'),
('Kolkata Central', 'Kolkata', 'Sourav Sen'),
('Bangalore East', 'Bangalore', 'Megha Rao'),
('Hyderabad Main', 'Hyderabad', 'Vikram Reddy'),
('Delhi Main', 'Delhi', 'Sunita Malhotra'),
('Mumbai Central', 'Mumbai', 'Ravi Deshmukh'),
('Pune Camp', 'Pune', 'Neha Kulkarni'),
('Lucknow Branch', 'Lucknow', 'Amit Tiwari'),
('Chennai South', 'Chennai', 'Karthik Subramanian'),
('Bangalore East', 'Bangalore', 'Arjun Shetty'),
('Delhi Main', 'Delhi', 'Poonam Sharma'),
('Kolkata Central', 'Kolkata', 'Debabrata Ghosh');
---------------------------------------------------------
CREATE VIEW GENERAL_ACCOUNT_VIEW3
AS
SELECT 
    ba.ACCOUNT_ID,
    ba.ACCOUNT_TYPE,
    b.BRANCH_NAME,
    b.CITY
FROM BANK_ACCOUNT ba
JOIN BRANCH b 
    ON ba.BRANCH_NAME = b.BRANCH_NAME;

----------WE'LL PERFORM JOIN----WITH VIEW---------------
CREATE VIEW GENERAL_ACCOUNT_VIEW4
AS
SELECT 
    ba.ACCOUNT_ID,
    ba.ACCOUNT_TYPE,
    b.BRANCH_NAME,
    b.CITY
    MANAGER
FROM BANK_ACCOUNT ba
JOIN BRANCH b 
    ON ba.BRANCH_NAME = b.BRANCH_NAME;

-----------------------------------------------------------
SELECT * 
FROM GENERAL_ACCOUNT_VIEW3;


use Coachx_Training

select * from Patients
select * from Doctors

------------------------------------------------------------

CREATE VIEW BSMS
AS 
SELECT BK.TITLE,BK.DUE_DATE,MB.CITY,MB.NAMES FROM BOOKS BK
JOIN
MEMBERS MB
ON
BK.MEMBER_ID=MB.MEMBER_ID
WHERE CITY = 'MUMBAI'
;

SELECT * FROM BSMS


--------------CASE STATEMENTS--------------------------------------------------------------------------------------


SELECT * From [dbo].[Orders]
-------------------------------------------------------------------------------------------------------------------
-----CASE1----
-----CLASSIFY PROFIT LEVEL

SELECT [Order ID],Profit,
	CASE 
		WHEN Profit>1000 THEN 'HIGH'
		WHEN Profit>5000 THEN 'MODERATE'
	ELSE 'LOW'
	END AS PROFIT_CATEGORY
FROM Orders


-----CASE2------
-----SEGMENT CUSTOMERS BY REGION

SELECT [Customer Name],[Order Date],[Product Name],Region,
	case
	when Region ='east' then 'zone 1'
	when region ='west' then 'zone 2'
	when Region = 'south' then 'zone 3'
	else 'others'
	end as zone
FROM Orders

------
----CASE 3
----Mark late shipment orders

SELECT [Ship Mode], [Ship Date],[Customer Name], City,
CASE
WHEN [Ship Date]>'2016-06-01' THEN 'LATE'
ELSE 'ON TIME'
END AS OK

From [dbo].[Orders]



----------------------------------------------------------------------
----COMMIT
----ROLLBACK
----SAVEPONT
----Insert the customer detail and commit the transaction


--
SELECT * From [dbo].[Orders]
--
BEGIN TRANSACTION
INSERT INTO [dbo].[Orders] VALUES
(10000,'CA-2025-12345','2025-08-24','2025-08-28','SECOND CLASS','RR-12345',
'PRAFUL SAM','CONSUMER','INDIA','PUNE','MH',411021,'WEST','CN-12345','TECH','LAPTOP','ABC',50000,1,0,0)

COMMIT;

SELECT * From [dbo].[Orders]
WHERE [Customer Name]= 'PRAFUL SAM'


-------------------------------------------------------------------------------------------------------------
------------TOP CALAUS IN SQL
---SYNTAX

SELECT TOP (NUMBER PERCENT) COLUMN_NAME(S)
FROM TABLE_NAME
WHERE CONDITION
ORDER BY COLUMN NAME

COLUMN_NAME(s) -----NAME OF COLUMN TOU WANT IN RESULT
-------------------------------------------------------------
-------Get the top 5 customers by sales

SELECT TOP 10 * FROM Orders
ORDER BY SALES DESC


---------30-8-2025 Saturaday------------------------------------------------------------------------------------------



SELECT * FROM Orders;
-- SUB QUERY, WINDOWS FUCTION, STORED PROCEDURE, CTE--

--STORED PROCEDURE--
--SYNTAX--
create procedure procedure_name
@parameter1 datatype,
@parameter2 datatype
as 
begin
--SQL STATEMENTS
END
-----------------------------------------------------------------------------------------------------------------
--SCENIORES--

--1. GET THE SALES SUMMARY--
CREATE PROCEDURE GET_SALES_SUMMARY
AS
BEGIN
SELECT 
SUM(SALES) AS TOTAL_SALES,
COUNT(*) as TOTAL_ORDERS,
AVG(SALES) AS AVG_OF_SALES
FROM Orders
END

----------------------------------
EXEC GET_SALES_SUMMARY;
-----
DROP PROCEDURE GET_SALES_SUMMARY-- for deleting

-------------------------------------------------------------------------------------------------------------------
--2. Customer Orders by Region
Create PROCEDURE GETCUSTOMERORDERSBYREGION
@REGION VARCHAR (100) 
AS
BEGIN

SELECT [Customer Name],
COUNT(*) as TOTALORDERS,
SUM(SALES) AS TOTALSALES
FROM ORDERS

WHERE Region=@REGION
GROUP BY [Customer Name]
ORDER BY TOTALSALES DESC

END

---
EXEC GETCUSTOMERORDERSBYREGION
@REGION= 'WEST'

---FOR MULIPLE REGION---

CREATE PROCEDURE GETCUSTOMERORDERSBYMULTIREGION
    @REGION1 VARCHAR(100),
    @REGION2 VARCHAR(100)
AS
BEGIN
    SELECT [Customer Name],
           COUNT(*) AS TOTALORDERS,
           SUM(SALES) AS TOTALSALES
    FROM ORDERS
    WHERE Region IN (@REGION1, @REGION2)
    GROUP BY [Customer Name]
    ORDER BY TOTALSALES DESC;
END;

----
EXEC GETCUSTOMERORDERSBYMULTIREGION @REGION1 = 'WEST', @REGION2 = 'EAST';

----------------------------------------------------------------------------------------------------------------
----SUB QUERY----
select COLUMN_NAME
FROM TABLE_NAME----------MAIN QUERY
WHERE COLUMN_NAME OPERATOR 
(SELECT COLUMN_NAME FROM TABLE_NAME WHERE CONDITION)-100-------------------SUBQUERY

----------------------------------------------------------------------------------------------------------------
---PRODUCT WITH ABOVE AVERAGE SALES-----
SELECT
 [Product Name],AVG(SALES) as AvgSales FROM Orders
GROUP BY [Product Name]
order by AvgSales
-----------------------------
SELECT [Product Name], SALES FROM Orders    
WHERE SALES >
(SELECT AVG(SALES) FROM Orders)
ORDER BY SALES DESC

------------------------------------------------------------------------------------------------------------------
--customer in top sales in region
SELECT DISTINCT [CUSTOMER NAME], REGION, SALES FROM ORDERS

WHERE REGION IN 

(SELECT REGION FROM ORDERS
GROUP BY REGION
HAVING  SUM(SALES)>10000);
--------------------------------------------------------
SELECT TOP 3 [CUSTOMER NAME], REGION FROM ORDERS
WHERE REGION IN
(SELECT REGION FROM ORDERS
GROUP BY REGION
HAVING SUM(SALES) > 10000)

------------------------------------------
select Category,
SUM(Sales) AS TotalSales
from Orders
Group by Category
having SUM(Sales) > 50000
order by TotalSales desc;
 
 --------------------------------
 select * from Orders

 --------------------------------
 -----window functions-----31-8-2025-----
 ---SYNTAX


 function_name (expression)
OVER (
    [PARTITION BY column1, column2, ...]
    [ORDER BY column1, column2, ...]
    [ROWS or RANGE frame_spec]
)
-------------------------------------
WINDOW_FUNCTION() OVER (
[PARTITION BY COLUMN1, COLUMN2]
[ORDER BY COLUMN3]
[ROWS/RANGE Specification]

------------------------------------------------------------------------------------------------------------
----SUM() WITH PARTITION BY
----syntax for scenario
SUM() OVER (
[PARTITION BY Group_column]
[ORDER BY sort_column]

    --Running total of Sales by Region

     select Region, [Order Date], [Customer Name], Sales,
     SUM(SALES) OVER(
     PARTITION BY REGION
     ORDER BY [ORDER DATE]
     ) AS Running_total_of_Sales_by_Region
     from ORDERS

     ORDER BY REGION,[Order Date];
    --------
    -- Running total of Sales by Region



--Create calculate for each region

----Sort rows by date within each region

----Add a sales from first row from current row to each region

----each region starts its running total from zero



-----------how max sales in each category for comparion--------

SELECT Category, [Product Name], SALES,
MAX(SALES) OVER
(
PARTITION BY CATEGORY ) AS MAX_SALES_IN_CATEGORY,
ROUND(SALES/MAX(SALES) OVER ( PARTITION BY CATEGORY) *100,2) AS PERCENT_OF_MAX FROM ORDERS
ORDER BY CATEGORY, SALES DESC


--------------RANK()------STANDARD RANKING

----To assign rank with gaps when there are ties

-- RANK CUSTOMER BY TOTAL SALES--


Select TOP 10 [Customer Name], Sum(Sales) As Toatl_Sales,
Rank() Over (Order By Sum(Sales) DESC) As Customer_Rank
From Orders
Group By [Customer Name]
Order By Customer_Rank

-----------
Select top 10[Customer Name], Region, Sum(Sales) As Toatl_Sales,
Rank() Over (Partition by region Order By Sum(Sales) DESC) As Customer_Rank
From Orders
Group By [Customer Name], Region
Order By Customer_Rank

-----
WITH RankedCustomers AS (
    SELECT
        [Customer Name],
        Region,
        SUM(Sales) AS TOTAL_SALES,
        RANK() OVER (
            PARTITION BY Region
            ORDER BY SUM(Sales) DESC
        ) AS CUSTOMER_RANK_IN_REGION
    FROM Orders
    GROUP BY [Customer Name], Region
)
SELECT 
    Region,
    [Customer Name],
    TOTAL_SALES,
    CUSTOMER_RANK_IN_REGION
FROM RankedCustomers
WHERE CUSTOMER_RANK_IN_REGION <= 3  -- Filter for only the top 3 in each region!
ORDER BY Region, CUSTOMER_RANK_IN_REGION;

-----Rank customers by Total Sales--
SELECT TOP 100 [Customer Name], REGION, SUM(SALES) AS TOTAL_SALES,
RANK() OVER (PARTITION BY REGION ORDER BY SUM(SALES) DESC) AS CUSTOMER_RANK, DENSE_RANK() OVER (PARTITION BY REGION ORDER BY SUM(SALES) DESC) AS CUSTOMER_DENSE_RANK
FROM Orders
GROUP BY [Customer Name], REGION
ORDER BY CUSTOMER_RANK, REGION
------------------------

--Update with CASE

UPDATE Table_name

SET Column_name = CASE 
                 when condition then value_1
                 when condition then value_2
                 ELSE DEFAULT_DOMAIN

             END
Where conditon

----------------
---SIMPLE UPDATE
---ADD Order size categories based on quantity
update table_name
set column_name =value
    when condition then value_1
    when condition then value_2
    else default domain
end

where condition

--------------------------

------------------------------------

ALTER TABLE ORDERS
ADD ORDER_SIZE_CATEGORY CHAR(100)
-------------------------------------
UPDATE Orders
SET ORDER_SIZE_CATEGORY  = CASE
                   WHEN Quantity=1 THEN 'Single Item'
                     WHEN Quantity between 2 and 5 THEN 'Small Order'
                     WHEN Quantity between 6 and 10 THEN 'Medium Order'
                     WHEN Quantity>10 THEN 'LARGE ORDER'
                     ELSE 'UNKNOWN'
                  END
WHERE ORDER_SIZE_CATEGORY IS NULL 
--------------------------------------
select * from Orders
--------------------------------------
select [Customer Name],[Ship Mode],Sales from Orders
where  [Ship Mode]='standard class'

-----------------------------------
select REGION,
sum(Sales) as TP

from Orders
group by region
------------------------------------
--REMOVE ORDERS WITH QUANTITY LESS THAN 5

DELETE FROM Orders
WHERE Quantity<5  ---------dont run data will delete

-----query to find duplicate order_id count

select [Order ID],count(*) as duplicate_count from Orders
group by [Order ID]
having COUNT(*) > 1;




