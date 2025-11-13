create database companyDB;
use companyDB;
-- BÀI 1
create table employees(
employeeid int primary key,
firstname varchar(50),
lastname varchar(50)
);
-- BÀI 2
ALTER TABLE Employees
ADD HireDate DATE;
ALTER TABLE Employees
ADD Salary INT;
-- BÀI 3
INSERT INTO Employees (employeeid,FirstName, LastName, HireDate, Salary)
VALUES
    ('1','Nguyen', 'Van A', '2023-01-15', 65000),
    ('2','Tran', 'Thi B', '2022-11-01', 72000),
    ('3','Le', 'Hoang C', '2024-03-20', 60000);
-- BÀI 4
    update  employees
    set Salary = 4800
    where employeeid = 2;
    SET SQL_SAFE_UPDATES = 0;
    UPDATE employees
	SET HireDate = '2021-08-01'
	WHERE FirstName = 'David';
    SET SQL_SAFE_UPDATES = 1;
-- BÀI 5
DELETE FROM Employees
WHERE EmployeeID = 1;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM Employees
WHERE Salary < 5000; 
SET SQL_SAFE_UPDATES = 1;   
-- BÀI 6
select *
from employees;
select *
from employees
where Salary > 5000;
select *
from employees
order by HireDate desc;
-- BÀI 7
alter table employees
add departmentname varchar(50);  
SELECT DepartmentName,
COUNT(EmployeeID) AS NumberOfEmployees FROM Employees GROUP BY DepartmentName;
SELECT DepartmentName,
AVG(Salary) AS AverageSalary FROM Employees GROUP BY DepartmentName;
SELECT DepartmentName,
AVG(Salary) AS AverageSalary FROM Employees
GROUP BY DepartmentName
HAVING AVG(Salary) > 5000;


  

