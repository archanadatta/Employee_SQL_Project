#1. Create a database named employee, then import data_science_team.csv 
#proj_table.csv and emp_record_table.csv into the employee database from the given resources.

create database employee;
use employee;

#2. Create an ER diagram for the given employee database.

#3. Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, and 
#DEPARTMENT from the employee record table, and make a list of employees and details of their department.
 
select EMP_ID,FIRST_NAME,LAST_NAME,GENDER,DEPT from emp_record_table
order by DEPT;

#4. Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPARTMENT, and EMP_RATING if the EMP_RATING is:  
#● less than two ● greater than four ● between two and four

select EMP_ID,FIRST_NAME,LAST_NAME,GENDER,DEPT,EMP_RATING from emp_record_table
where EMP_RATING<2;

select EMP_ID,FIRST_NAME,LAST_NAME,GENDER,DEPT,EMP_RATING from emp_record_table
where EMP_RATING>4;

select EMP_ID,FIRST_NAME,LAST_NAME,GENDER,DEPT,EMP_RATING from emp_record_table
where EMP_RATING between 2 and 4;

#5. Write a query to concatenate the FIRST_NAME and the LAST_NAME of employees in the Finance department from the employee table and then give 
#the resultant column alias as NAME.

select concat(FIRST_NAME,' ',LAST_NAME) as NAME from emp_record_table
where DEPT= 'FINANCE';

#6. Write a SQL query to retrieve the employee ID, first name, role, and 
#department of employees who hold leadership positions (Manager, President, or CEO).

SELECT m.FIRST_NAME AS Manager_Name, COUNT(e.EMP_ID) AS No_Employees_Reporting FROM emp_record_table e
JOIN emp_record_table as m 
on m.EMP_ID=e.MANAGER_ID
GROUP BY MANAGER_NAME;

#6. Write a SQL query to retrieve the employee ID, first name, role, and 
#department of employees who hold leadership positions (Manager, President, or CEO).

select EMP_ID,FIRST_NAME,ROLE,DEPT from emp_record_table
where ROLE in ('MANAGER','PRESIDENT','CEO');

#7. Write a query to list all the employees from the healthcare and finance 
#departments using the union. Take data from the employee record table.

select *from emp_record_table where DEPT = 'Healthcare'
union
select *from emp_record_table where DEPT = 'Finance';

#8. Write a query to list employee details such as EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPARTMENT, and EMP_RATING grouped by dept. Also 
#include the respective employee rating along with the max emp rating for the department.

select EMP_ID,FIRST_NAME,LAST_NAME,ROLE,DEPT,EMP_RATING,
max(EMP_RATING) over (partition by DEPT) as MAX_EMP_RATING
from emp_record_table;

#9. Write a query to calculate the minimum and the maximum salary of the 
#employees in each role. Take data from the employee record table.

select ROLE, min(SALARY),max(SALARY) from emp_record_table
group by ROLE;

#10. Write a query to assign ranks to each employee based on their experience. 
#Take data from the employee record table.

select EMP_ID,FIRST_NAME,EXP, Rank() over(order by EXP) as Rank_Exp from emp_record_table;

#11. Write a query to create a view that displays employees in various countries 
#whose salary is more than six thousand. Take data from the employee record table.

CREATE OR REPLACE VIEW emp_sal_above_6k AS
select * from emp_record_table where SALARY>6000;

select * from emp_sal_above_6k;

#12. Write a nested query to find employees with experience of more than ten 
#years. Take data from the employee record table.

select *from emp_record_table
where EMP_ID in (select EMP_ID from emp_record_table where EXP>10);

#13. Write a query using stored functions in the project table to check whether 
#the job profile assigned to each employee in the data science team matches the organization’s set standard.

DELIMITER $$
USE `employee` $$
CREATE PROCEDURE emp_3plus_exp ()
BEGIN
select *from emp_record_table
where EXP>3;
END$$

DELIMITER ;

CALL emp_3plus_exp;

#13. Write a query using stored functions in the project table to check whether 
#the job profile assigned to each employee in the data science team matches 
#the organization’s set standard. 
#The standard being: 
#For an employee with experience less than or equal to 2 years assign 'JUNIOR DATA SCIENTIST', 
#For an employee with the experience of 2 to 5 years assign 'ASSOCIATE DATA SCIENTIST', 
#For an employee with the experience of 5 to 10 years assign 'SENIOR DATA SCIENTIST', 
#For an employee with the experience of 10 to 12 years assign 'LEAD DATA SCIENTIST', 
#For an employee with the experience of 12 to 16 years assign 'MANAGER'.

SELECT DS.EMP_ID,DS.FIRST_NAME,DS.LAST_NAME,DS.EXP,DS.ROLE AS Current_role,Check_Job_Profile(DS.EXP, DS.ROLE) AS Role_validation
FROM data_science_team DS
ORDER BY EXP DESC, Current_role ASC;

#14. Create an index to improve the cost and performance of the query to find 
#the employee whose FIRST_NAME is ‘Eric’ in the employee table after checking the execution plan.

select * from emp_record_table
where FIRST_NAME='Eric';

create index IDX_Fname
on emp_record_table(FIRST_NAME(50));

select * from emp_record_table
where FIRST_NAME='Eric';

#15. Write a query to calculate the bonus for all the employees, based on their 
#ratings and salaries (Use the formula: 5% of salary * employee rating). 

select *, SALARY * 0.05 *EMP_RATING as bonus from emp_record_table;

#16. Write a query to calculate the average salary distribution based on the 
#continent and country. Take data from the employee record table.

select CONTINENT,COUNTRY,avg(SALARY) as Average_Salary from emp_record_table
group by CONTINENT,COUNTRY with rollup;