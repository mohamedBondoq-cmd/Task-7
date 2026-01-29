--1)Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE DATABASE EMPLOYEE

USE EMPLOYEE

GO

CREATE SCHEMA EMPLOYEE 

GO

CREATE TABLE EMPLOYEE.EMPLOYEES(
emp_id int ,
emp_name varchar ,
emo_salary decimal
)


--2)Add a new column named "Department" to the "Employees" table with data type varchar(50)
ALTER TABLE EMPLOYEE.EMPLOYEES
ADD Department varchar(50)

--3)Remove the "Salary" column from the "Employees" table.
ALTER TABLE EMPLOYEE.EMPLOYEES
DROP COLUMN emo_salary


--4)Rename the "Department" column in the "Employees" table to "DeptName".
EXECUTE sp_rename 'EMPLOYEE.EMPLOYEES.Department' , 'DeptName' , 'column'


--5)Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE EMPLOYEE.Projects(
ProjID int ,
ProjName varchar
)


--6)Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE EMPLOYEE.EMPLOYEES
ALTER COLUMN emp_id int NOT NULL;

ALTER TABLE EMPLOYEE.EMPLOYEES
ADD constraint PK_EMPLOYEES PRIMARY key(emp_id)

--7)Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE EMPLOYEE.EMPLOYEES
ADD constraint UQ_EMPLOYEES_name UNIQUE (emp_name);


--8)Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE EMPLOYEE.Customers(
cust_id int ,
FirstName varchar ,
LastName varchar ,
Email varchar ,
Status varchar
)

--9)Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE EMPLOYEE.Customers
ADD constraint UQ_Customers_name UNIQUE (FirstName , LastName)

ALTER TABLE EMPLOYEE.Customers
ALTER COLUMN cust_id int NOT NULL;

ALTER TABLE EMPLOYEE.Customers
ADD constraint PK_Customers PRIMARY key(cust_id)

--10)Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE EMPLOYEE.Orders(
order_id int ,
cust_id int ,
orderdate datetime2 ,
TotalAmount decimal,
FOREIGN KEY(cust_id) references EMPLOYEE.Customers (cust_id) 
)

--11)Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE EMPLOYEE.Orders
ADD constraint CHK_Orders_TotalAmount CHECK(TotalAmount>0);

--12)Create a schema named "Sales" and move the "Orders" table into this schema.
GO

CREATE SCHEMA Sales
 
GO

ALTER SCHEMA Sales 
TRANSFER EMPLOYEE.Orders;

--13)Rename the "Orders" table to "SalesOrders."
EXECUTE sp_rename 'Sales.Orders' , 'SalesOrders'






