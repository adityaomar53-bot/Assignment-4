create database Adi;
use Adi;
create table Employee(
Emp_id int,
Name varchar(30),
Department_id varchar(4),
Salary int);

select * from employee;

insert into employee(Emp_id, Name, Department_id, Salary)
values
(101, "Abhishek", "D01", 62000),
(102, "Shubham", "D01", 58000),
(103, "Priya", "D02", 67000),
(104, "Rohit", "D02", 64000),
(105, "Neha", "D03", 72000),
(106, "Aman", "D03", 55000),
(107, "Ravi", "D04", 60000),
(108, "Sneha", "D04", 75000),
(109, "Kiran", "D05", 70000),
(110, "Tanuja", "D05", 65000);

Create Table Department(
Department_id varchar(4),
Department_Name varchar(30),
Location varchar(30));

select * from Department;

insert into Department (Department_id, Department_Name, Location)
values
("D01", "Sales", "Mumbai"),
("D02", "Marketing", "Delhi"),
("D03", "Finance", "Pune"),
("D04", "HR", "Bengaluru"),
("D05", "IT", "Hyderabad");

Create Table Sales(
Sale_id int,
Emp_id int,
Sale_Amount int,
Sale_Date date);

select * from sales;

insert into Sales (Sale_id, Emp_id, Sale_Amount, Sale_Date)
values
(201, 101, 4500, "2025-01-05"),
(202, 102, 7800, "2025-01-10"),
(203, 103, 6700, "2025-01-14"),
(204, 104, 12000, "2025-01-20"),
(205, 105, 9800, "2025-02-02"),
(206, 106, 10500, "2025-02-05"),
(207, 107, 3200, "2025-02-09"),
(208, 108, 5100, "2025-02-15"),
(209, 109, 3900, "2025-02-20"),
(210, 110, 7200, "2025-03-01");


#### Basic Level



## Answer 1


select * from employee
where salary > (select avg(salary) from employee);



## Answer 2

SELECT name, department_id, salary
FROM Employee
WHERE department_id = (
SELECT department_id
FROM Employee
GROUP BY department_id
ORDER BY AVG(salary) DESC
limit 1);



## Answer 3


select s.sale_id, e.Emp_id, e.name from employee e
inner join sales s 
on e.emp_id = s.emp_id;



## Answer 4


select s.sale_id, e.Emp_id, e.name, s.Sale_Amount from employee e
inner join sales s 
on e.emp_id = s.emp_id
order by Sale_amount desc
limit 1;



## Answer 5


select * from employee
where salary > (select salary from employee
where Name = "shubham");



### Intermediate Level



## Answer 1


select * from employee 
where Department_id = (select department_id from employee where name = "abhishek");



## Answer 2


select distinct e.department_id, d.Department_name from employee e
inner join department d 
on e.department_id = d.department_id
where salary > 60000;



## Answer 3


select distinct e.department_id, d.Department_name, Name, sale_amount from employee e
inner join department d 
on e.department_id = d.department_id
join sales s
on e.emp_id = s.emp_id
where e.emp_id = (select emp_id from sales
order by sale_amount desc
limit 1);



## Answer 4


select s.emp_id, e.Name, s.sale_amount from employee e
join sales s
on e.emp_id = s.emp_id
where sale_amount > (select avg(sale_amount) from sales);



## Answer 5


select sum(sale_amount) Total_sale from sales 
where sale_amount > (select avg(sale_amount) from sales);



### Advanced Level




## Answer 1


select emp_id from sales
where sale_amount is null;



## Answer 2


select Department_id, avg(salary) as avg_salary from Employee
group by Department_id
having avg_salary > 55000;



## Answer 3


select Department_Name, sum(Sale_Amount) as total_sale from Department d
join employee e
on d.department_id = e.department_id
join sales s
on s.emp_id = e.emp_id
group by department_name
having Total_sale > 10000;



## Answer 4


select Name, Sale_Amount from employee e
join sales s
on e.emp_id = s.emp_id
where s.emp_id = (select emp_id from sales
order by sale_amount desc 
limit 1
offset 1);



## Answer 5


select Name, Salary from employee e
join sales s
on e.emp_id = s.emp_id
where salary > (select salary from employee e
join sales s
on e.emp_id = s.emp_id
order by sale_amount desc
limit 1);