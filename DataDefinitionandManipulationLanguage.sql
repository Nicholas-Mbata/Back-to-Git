Create database EmployeeParticipation;
use EmployeeParticipation;
Create table TableEmployee(
Num_E int Primary Key,
EmpName VARCHAR (255),
Position VARCHAR(255),
Salary DECIMAL (10,2),
Num_S  INT, FOREIGN KEY (Num_S) References TableDepartment(Num_S));

create Table TableDepartment(
Num_S INT PRIMARY KEY,
Label varchar(255),
Manager_Name varchar(255));

create table TableProject(
Num_P INT Primary key,
Title VARCHAR (255),
Start_Date date,
End_Date date,
Num_S INT,foreign key(Num_S) REFERENCES TableDepartment(Num_S));

CREATE Table TableEmployeeProjects(
Num_E INT, foreign key(Num_E) references TableEmployee(Num_E),
Num_P int, foreign key(Num_P) REFERENCES TableProject(Num_P),
Project_Role VARCHAR (255));
Insert into TableDepartment(Num_S,Label,Manager_Name) #Inserting Values into the Departments Table. 
VALUES
(1,"IT",  "Alice Johnson"),
(2, "HR", "Bob Smith"),
(3, "Marketing","Clara Bennett");
Select*from TableDepartment;

Insert into TableProject(Num_P,Title,Start_Date,End_Date,Num_S) #Inserting record into the Projects Table.
VALUES
(201,"Website Redesign","2024-01-15","2024-06-30",1),
(202,"Employee Onboarding","2024-03-01","2024-09-01",2),
(203,"Market Research","2024-02-01","2024-07-31",3),
(204,"IT Infrastructure Setup","2024-04-01","2024-12-31",1);
select*from TableProject;

insert into TableEmployee(Num_E,EmpName,Position,Salary,Num_S) #Inserting records into Employee Table:
values
(101,  "John Doe",  "Developer",  60000.00,  1),
(102,  "Jane Smith",  "Analyst",  55000.00,  2),
(103,  "Mike Brown",  "Designer",  50000.00,  3),
(104,  "Sarah Johnson",  "Data Scientist",  70000.00,  1),
(105,  "Emma Wilson",  "HR Specialist",  52000.00,  2);

select*from TableEmployee;

insert into TableEmployeeProjects(Num_E, Num_P,Project_Role) #Inserting Values into the Employee Projects Table.
VALUES
(101,201,"Frontend Developer"),
(104,201,"Backend Developer"),
(102,202,"Trainer"),
(105,202,"Coordinator"),
(103,203,"Research Lead"),
(101,204,"Network Specialist");
SELECT*FROM TableEmployee;