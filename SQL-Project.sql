-- SQL PROJECT:
-- Students Databases Management of School

--  I am going to do the project of SQL.

-- step 1: create the database and tables.
-- create database schoolDB
-- use schoolDB

-- (table for storing student info)
-- create table students(
-- student_id int primary key,
-- first_name varchar(50),
-- last_name varchar(50),
-- date_of_birth date,
-- gender char(1)
-- )

-- select * from students

-- (table for storing course info)
-- create table course(
-- course_id int primary key,
-- course_name varchar(100),
-- credits int
-- )


-- (table for storing enrollment info)
-- create table enrollments(
-- enrollment_id int primary key,
-- student_id int,
-- course_id int,
-- enrollment_date date,
-- grade char(1),
-- foreign key (student_id) references students(student_id),
-- foreign key (course_id) references course(course_id)
-- )


-- step 2: insert sample data 1. *insert data into student table*
-- insert into students(student_id, first_name, last_name, date_of_birth, gender)values
-- (1,'john','doe','2000-01-15','M'),
-- (2,'jane','smith','1999-03-22','F'),
-- (3,'mike','johnson','2001-07-30','M'),
-- (4,'emily','davis','2002-10-05','F')


-- (2.insert data into course table)
-- insert into course(course_id, course_name, credits) values
-- (1,'mathematics',3),
-- (2,'english',4),
-- (3,'computer science',3),
-- (4,'history',3)


-- (3.insert data into enrollement table)
-- insert into enrollments(enrollment_id, student_id, course_id, enrollment_date, grade)values
-- (1,1,1,'2023-01-15','A'),
-- (2,2,2,'2023-01-16','B'),
-- (3,1,3,'2023-01-17','A'),
-- (4,3,1,'2023-01-18','C'),
-- (5,4,4,'2023-01-19','B') 

-- step 3: write SQL queries. 1. retrive all students
-- select * from students

-- (2.retrive all courses)
-- select * from course

-- (3.retrive all enrollments)
-- select * from enrollments

-- (4.get the names of students enrolled in a specific courses)
-- select students.first_name, students.last_name from students
-- join enrollments on students.student_id = enrollments.student_id
-- where enrollments.course_id = 1


-- (5.get the list of courses a specific student is enrolled in)
-- select course.course_name from course join
-- enrollments on course.course_id = enrollments.course_id where 
-- enrollments.student_id = 1


-- -- (6.get the average grade of a specific course)
-- select course.course_name, avg(case
-- when grade = 'A' then 4.0
-- when grade = 'B' then 3.0
-- when grade = 'C' then 2.0
-- when grade = 'D' then 1.0
-- else 0.0 
-- end) as average_grade from course
-- join enrollments on course.course_id = enrollments.course_id 
-- where course.course_id = 1 group by
-- course.course_name


-- (7. count the number of students in each course)
-- select course.course_name, count(enrollments.student_id) as student_count from course
-- join enrollments on course.course_id = enrollments.course_id group by
-- course.course_name

-- (8. list all students with their enrolled course)
-- select students.first_name, students.last_name, course.course_name from students
-- join enrollments on students.student_id = enrollments.student_id join course on 
-- course.course_id = enrollments.course_id order by students.last_name, students.first_name


-- step 4: advanced sql queries *find students with no enrollments*
-- select students.first_name, students.last_name
-- from students
-- left join enrollments on students.student_id = enrollments.student_id where enrollments.student_id is null


-- (10. get the total number of enrollments per students) 
-- select students.first_name, students.last_name, count(enrollments.enrollment_id) 
-- as total_enrollments from students 
-- left join enrollments on students.student_id = enrollments.student_id group by students.student_id,
-- students.first_name, students.last_name

-- (11.find the highest grade for each course)
-- select course.course_name, max(enrollments.grade) as highest_grade
-- from course
-- join enrollments on course.course_id = enrollments.course_id 
-- group by course.course_name


-- (12.calculate the average grade per students)
-- select students.first_name, students.last_name, 
-- avg(case
-- when grade = 'A' then 4.0
-- when grade = 'B' then 3.0
-- when grade = 'C' then 2.0
-- when grade = 'D' then 1.0
-- else 0.0 
-- end) as average_grade from students
-- join enrollments on  students.student_id = enrollments.student_id 
-- group by students.first_name, students.last_name

--  (13. identify courses with more than 2 students enrolled)
-- select course.course_name, count(enrollments.student_id) as student_count
-- from course
-- join enrollments on course.course_id = enrollments.course_id
-- group by course.course_name 
-- having count(enrollments.student_id) > 2

-- (14. list students and their grades for a specific course)
-- select students.first_name, students.last_name, enrollments.grade
-- from students
-- join enrollments on students.student_id = enrollments.student_id
-- where enrollments.course_id = 1 (replcae with the course_id you are intrested in)

-- (15. get enrollments details for students born after a specific date)
-- select students.first_name, students.last_name, enrollments.enrollment_date, course.course_name
-- from students
-- join enrollments on students.student_id = enrollments.student_id
-- join course on enrollments.course_id = course.course_id 
-- where students.date_of_birth > '2000-01-01' (replace with rhw date you are intrested in)

-- step 5: adding new features (16.* addatable for teachers *)
-- create table teachers(
-- teacher_id int primary key,
-- first_name varchar(50),
-- last_name varchar(50),
-- hire_date date)

-- (17. link courses to teachers)
-- alter table course
-- add teacher_id int,
-- add foreign key (teacher_id) references teachers(teacher_id)

-- 18. insert sample data into teachers table
-- insert into teachers(teacher_id, first_name, last_name, hire_date) values
-- (1, 'alice', 'brown', '2015-08-01'),
-- (2, 'bob', 'green', '2018-01-15')


-- update course set teacher_id = 1 where course_id in(1,2)  (assigned mathematics,english)
-- update course set teacher_id = 2 where course_id in(3,4)  (assigned computer science, history)

-- step 6: (more complex queries)
-- (19. find courses taught by each teacher)
-- select teachers.first_name as teacher_first_name,
-- teachers.last_name as teacher_last_name, course.course_name
-- from teachers
-- join course on teachers.teacher_id = course.teacher_id

-- (20. calculate average grade given by each teacher)
-- select teachers.first_name, teachers.last_name, 
-- avg(case
-- when grade = 'A' then 4.0
-- when grade = 'B' then 3.0
-- when grade = 'C' then 2.0
-- when grade = 'D' then 1.0
-- else 0.0
-- end) as average_grade from teachers
-- join course on teachers.teacher_id = course.teacher_id
-- join enrollments on course.course_id = enrollments.course_id
-- group by teachers.first_name, teachers.last_name

--  (21. list teachers and the number of courses they teach)
-- select teachers.first_name, teachers.last_name, count(course.course_id) as course_count
-- from teachers
-- left join course on teachers.teacher_id = course.teacher_id
-- group by teachers.first_name, teachers.last_name


