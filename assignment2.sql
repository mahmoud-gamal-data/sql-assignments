use sql_practice;
select *
from students;

-- A- Basic Questions:
-- 1- Query the totalnumber of records.
select count(recordid)
from students;

-- 2-  Query the average grade of all students.
select avg(grade)
from students;

-- 3- Query the highest grade obtained.
select max(grade)
from students;
 
-- 4- Query the lowest grade obtained.
select min(grade)
from students;

-- 5- Query the number of distinct students.
select count(distinct studentid)
from students;

-- 6- Query the average grade for each course.
select courseid course,avg(grade) grade
from students
group by course;

-- 7- Query the number of students in each department.
select department , count(studentid) tot_student
from students
group by department;

-- 8- Query the maximum grade for each course.
select courseid course,max(grade)
from students
group by course;

-- 9- Query the minimum grade for each department.
select department,min(grade) grade
from students
group by department; 

-- 10- Query the number of courses taken by each student
select studentid student,count(courseid) tot_courses
from students
group by student;


-- B- Intermediate Questions:
-- 11- Query courses where the average grade is greater than 75.
select courseid courses, avg(grade) avg_grade
from students
group by courses
having avg(grade)>75;

-- 12- Query students who have taken more than 3 courses.
select studentid tot_students,count(courseid) courses
from students
group by tot_students
having count(courseid) > 3 ;

-- 13- Query departments where the average grade is less than 65.
select department, avg(grade) grade
from students
group by department
having avg(grade)<65;

-- 14- Query students whose maximum grade is 100.
select studentid tot_students,max(grade) grade
from students
group by tot_students
having max(grade)=100;


-- C- Advanced Questions:
-- 15- Query students who have taken at least 4 courses and whose average grade is greater than 80.
select studentid tot_students,count(courseid) courses,avg(grade)grade
from students
group by studentid
having courses>=4
and grade >80;

-- 16- Query departments where the maximum grade is at least twice the average grade.
select department ,max(grade) max_grade,avg(grade) avg_grade
from students
group by department
having max(grade) >= 2 * avg(grade);

-- 17- Query students whose lowest grade is greater than 70.
select studentid student ,min(grade) grade
from students
group by student
having grade >70 
order by grade;

