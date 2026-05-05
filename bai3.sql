create database chuyen_sau;

use chuyen_sau;

create table Patients(
	Patient_ID int primary key,
    Full_Name varchar(100)
);

CREATE TABLE Departments (
	Dept_ID INT PRIMARY KEY,
	Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
	Invoice_ID INT PRIMARY KEY,
	Patient_ID INT,
	Dept_ID INT,
	Amount DECIMAL(10, 2),
    foreign key (Patient_ID) references Patients(Patient_ID),
    foreign key (Dept_ID) references Departments(Dept_ID)
);

insert into Patients
values
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');


INSERT INTO Departments 
VALUES 
(1, 'Nội' ), 
(2, 'Ngoại' );

INSERT INTO Invoices 
VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

create view Department_Revenue_View as
select 
	D. `Dept_Name`,
    COUNT(I.`Patient_ID`) AS `Tổng số bệnh nhân`,
    SUM(I.`Amount`) AS `Tổng danh thu`
    FROM `Invoices` I 
    INNER JOIN `Departments` D ON D.`Dept_ID` = I. `Dept_ID`
    GROUP BY D. `Dept_Name`;

-- Hệ thống lỗi The target table Department_Revenue_View of the UPDATE is not updatable	
update Department_Revenue_View 
set `Tổng danh thu` = 999999999
where Dept_Name = 'Nội';





