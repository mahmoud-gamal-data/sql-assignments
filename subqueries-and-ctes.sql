create database assignment4;
use assignment4;

-- Questions (subquery):
/*1. From the following tables, write a SQL query to calculate the average price of
each company’s products along with the company name.
Return company_name and average_price.*/

select c.company_name c, (select avg(i.price) from items i where i.company_id=c.company_id) avg_price
from company c;

/*2. Write a SQL query to find all companies where the average item price is greater
than the overall average price of all products.
Return company_name and average_price.*/

select company_name,avg(price) avgPrice
from company c
join items i on i.company_id=c.company_id
group by company_name
having avg(price)>(select avg(price) from items);


/*3. From the following tables, write a SQL query to find all employees who work in
departments whose department budget is greater than the average department budget.
Return emp_id, emp_fname, emp_lname, and dept_code.*/
select *
from employees
where emp_dept in (
select dept_code
from departments
where dept_budget >(
select avg(dept_budget)
from departments));


/*4. Write a SQL query to find departments which have more employees than the
average number of employees per department.
Return dept_code and dept_name.*/
select dept_code,dept_name,count(*) more_employees
from departments d
join employees e on e.emp_dept=d.dept_code
group by dept_code,dept_name
having count(*)>(
select avg(tot_emp) avg_tot_emp
from (select emp_dept, count(*) tot_emp
from employees e 
group by emp_dept) _tot_emp
);

/*5. From the following tables, write a SQL query to find all items whose price is less
than the average price of items for the same company.
Return item_id, item_name, price, and company_id.*/
select *
from items i
join company c on c.company_id=i.company_id
where price<(
select avg(price)
from items it
where it.company_id=c.company_id
);

/*Questions(CTE):*/
/*Q1
Create a CTE that calculates the average item price,
then display all items whose price is greater than the average.*/
/* my first attempt - the CTE returned an unnamed column, so there was no price inside it
with avg_item as (
select avg(price)
from items)
select *
from items
where price > (select avg(price) from avg_item);
*/

-- fixed: name the column in the CTE and read it from there
with avg_item as (
    select avg(price) as avg_price
    from items
)
select i.*
from items i
cross join avg_item a
where i.price > a.avg_price;

/*Q2
Create a CTE that calculates the total number of items per company,
then display company name and item count.*/
with tot_items as(
select count(*),company_name
from items i
join company c on i.company_id=c.company_id
group by company_name
)
select company_name,(select count(*) from tot_items) total
from company c;

-- another solving
with tot_items as(
select count(*),company_id
from items i
group by company_id
)
select company_name,(select count(*) from tot_items) total
from company c
join tot_items ti on ti.company_id=c.company_id;

/*Q3
Using a CTE, calculate the average price per company,
then display companies where the average price is greater than 2000.*/

with company_avg as(
 select company_id, avg(price) avg_price
    from items
    group by company_id
)
select c.company_name, ca.avg_price
from company_avg ca
join company c on ca.company_id = c.company_id
where ca.avg_price > 2000;

/*Q4
Create a CTE that joins employees_new and departments_new
to display employee full name and department name.*/

with employee_dept as(
select concat(e.emp_fname,' ',e.emp_lname) full_name,dept_name
from employees e
join departments d on e.emp_dept=d.dept_code)
select * from employee_dept;

/*Q5
Using a CTE, find departments where the department budget is greater than the average
budget.
*/

with bbudget as (
    select avg(dept_budget) avg_budget
    from departments
)
select *
from departments
where dept_budget > (
    select avg_budget
    from bbudget
);
