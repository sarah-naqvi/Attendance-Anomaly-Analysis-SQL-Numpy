create database Attendance_System;
USE Attendance_System;

CREATE TABLE Departments(
Dept_id INT PRIMARY KEY NOT NULL, 
Dept_name VARCHAR(20));

ALTER TABLE Departments
MODIFY Dept_name VARCHAR(20) NOT NULL;
SELECT * FROM Departments;

CREATE TABLE Employees(
Emp_id INT PRIMARY KEY,
Emp_name VARCHAR(50) NOT NULL,
Dept_id INT,
Join_Date DATE NOT NULL,
Status VARCHAR(20) NOT NULL,
FOREIGN KEY (Dept_id) REFERENCES Departments(Dept_id));

CREATE TABLE Attendance_logs(
Emp_id INT,
Date DATE,
Status VARCHAR(10),
 PRIMARY KEY(Emp_id, Date),
FOREIGN KEY (Emp_id) REFERENCES Employees(Emp_id));

INSERT INTO Departments ( Dept_id , Dept_name)
VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance');

select * from Departments;

Insert into Employees (Emp_id, Emp_name, Dept_id, Join_Date, Status)
VALUES 
(1, "Rahul", 101, '2025-05-10', "active"),
(2, "Insiya", 101, '2025-03-12',"active"), 
(3, "Vedika", 102, '2025-05-03', "active"),
(4, "Ram", 102, '2025-03-05',"inactive"),
(5,"Rameez",103, '2025-04-02', "active"),
(6, "Amaan", 103, '2025-05-11',"inactive");

select * from Employees;

SELECT 
    e.emp_name,
    a.date,
    a.status
FROM attendance_logs AS a
INNER JOIN employees AS e
ON a.emp_id = e.emp_id
WHERE e.emp_name = 'Rahul'
ORDER BY a.date;


INSERT INTO attendance_logs (emp_id, date, status)
VALUES
-- 10 May 2025
(1, '2025-05-10', 'present'),
(2, '2025-05-10', 'present'),
(3, '2025-05-10', 'present'),
(4, '2025-05-10', 'absent'),

-- 11 May 2025
(1, '2025-05-11', 'present'),
(2, '2025-05-11', 'absent'),
(3, '2025-05-11', 'present'),
(4, '2025-05-11', 'present'),

-- 12 May 2025
(1, '2025-05-12', 'present'),
(2, '2025-05-12', 'present'),
(3, '2025-05-12', 'absent'),
(4, '2025-05-12', 'present'),

-- 13 May 2025
(1, '2025-05-13', 'absent'),
(2, '2025-05-13', 'present'),
(3, '2025-05-13', 'absent'),
(4, '2025-05-13', 'present'),

-- 14 May 2025
(1, '2025-05-14', 'present'),
(2, '2025-05-14', 'present'),
(3, '2025-05-14', 'present'),
(4, '2025-05-14', 'absent');

SELECT * FROM attendance_logs
ORDER BY date, emp_id;

select e.emp_name , count(*) as present_days
from attendance_logs as a
inner join Employees as e
on a.emp_id = e.emp_id 
where a.status ='present'
group by e.emp_name;

select e.emp_name ,
count(*) as total_record,
sum(a.status= 'present') as present_days
from attendance_logs as a
inner join Employees as e
on a.emp_id= e.emp_id
group by e.emp_name;

select e.emp_name ,
sum(a.status ='present') as present_days 
from attendance_logs as a
inner join Employees as e
on a.emp_id= e.emp_id
group by e.emp_name 
having sum(a.status ='present') < 3; 

select e.emp_name ,
sum(a.status ='absent') as absent_days
from attendance_logs as a
inner join Employees as e
on a.emp_id = e.emp_id 
group by e.emp_name 
having sum(a.status ='absent') >=2;

select e.emp_name,
count(a.status= 'absent') as total_absent_employee
from attendance_logs as a
inner join Employees as e
on a.emp_id = e.emp_id 
group by e.emp_name 
having count(a.status= 'absent') >= 2;

select d.Dept_name,
sum(a.status ='present') as present_days
from departments as d
left join Employees as e
on d.Dept_id = e.Dept_id
left join attendance_logs as a
on e.emp_id = a.emp_id
group by d.Dept_id;

select d.Dept_name,
sum(a.status ='absent') as absent_days
from departments as d
left join Employees as e
on d.Dept_id = e.Dept_id
left join attendance_logs as a
on e.emp_id = a.emp_id
group by d.Dept_id;

SELECT
    date,
    CASE 
        WHEN status = 'present' THEN 1
        ELSE 0
    END AS attendance_value
FROM attendance_logs
ORDER BY date;
