----====== GREENWOOD ACADEMY - ASSIGNMENT=======         


-----Q1. Create schema-----

create schema greenwood_academy;

set search_path to greenwood_academy;

----Q2. create tables----

---- table 1 - students

create table students (
student_id int primary key ,
first_name VARCHAR (50) not null,
last_name VARCHAR (50) not null ,
gender varchar (1),
date_of_birth date ,
class varchar(10),
city varchar(50)
);


---Q3. --create table - subjects---------


create table subjects(
	subject_id int primary key, 
	subject_name varchar(100) not null unique,
	department varchar(50),
	teacher_name varchar(100),
	credits int 
);



-----Q4. --- create table - exam_results-----

create table exam_results(
result_id int primary key ,
student_id int not null ,
subject_id int not null,
marks		int  not null,
exam_date 	DATE,
grade		varchar(2)
);

-----Q5.--- forgort to add phone number in students table------- 
--- add columns - phone_number--------

alter table students
add column phone_number varchar(20);


-----Q6. -- rename credits column in subjects tabel to 'credit_hour'-----

alter table subjects
rename credits to credit_hours;

-----Q7. -- PHONE_NUMBER COLUMN - NOT NEEDED - DELETE column by using  "drop" -----

alter table students
drop column phone_number;

--========================== SECTION B -- Filling the Database (DML: INSERT, UPDATE, DELETE)=======-----

----Q8. -- inset student data in the students table ------------


INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, class, city)
VALUES
    (1,  'Amina',    'Wanjiku',  'F', '2008-03-12', 'Form 3', 'Nairobi'),
    (2,  'Brian',    'Ochieng',  'M', '2007-07-25', 'Form 4', 'Mombasa'),
    (3,  'Cynthia',  'Mutua',    'F', '2008-11-05', 'Form 3', 'Kisumu'),
    (4,  'David',    'Kamau',    'M', '2007-02-18', 'Form 4', 'Nairobi'),
    (5,  'Esther',   'Akinyi',   'F', '2009-06-30', 'Form 2', 'Nakuru'),
    (6,  'Felix',    'Otieno',   'M', '2009-09-14', 'Form 2', 'Eldoret'),
    (7,  'Grace',    'Mwangi',   'F', '2008-01-22', 'Form 3', 'Nairobi'),
    (8,  'Hassan',   'Abdi',     'M', '2007-04-09', 'Form 4', 'Mombasa'),
    (9,  'Ivy',      'Chebet',   'F', '2009-12-01', 'Form 2', 'Nakuru'),
    (10, 'James',    'Kariuki',  'M', '2008-08-17', 'Form 3', 'Nairobi');



---- Q9. -- Insert subject date into the subjects table ------

insert into subjects (subject_id, subject_name, department, teacher_name,credit_hours)
	values 
		(1,  'Mathematics',       'Sciences',   'Mr. Njoroge',   4),
    	(2,  'English',           'Languages',  'Ms. Adhiambo',  3),
   	 	(3,  'Biology',           'Sciences',   'Ms. Otieno',    4),
    	(4,  'History',           'Humanities', 'Mr. Waweru',    3),
   	 	(5,  'Kiswahili',         'Languages',  'Ms. Nduta',     3),
    	(6,  'Physics',           'Sciences',   'Mr. Kamande',   4),
    	(7,  'Geography',         'Humanities', 'Ms. Chebet',    3),
    	(8,  'Chemistry',         'Sciences',   'Ms. Muthoni',   4),
    	(9,  'Computer Studies',  'Sciences',   'Mr. Oduya',     3),
    	(10, 'Business Studies',  'Humanities', 'Ms. Wangari',   3);




---- Q10. -- Inset exam results into the exam_results table -----

insert into exam_results( result_id, student_id,subject_id,marks,exam_date,grade)
	values 
			(1,  1, 1, 78, '2024-03-15', 'B'),
    		(2,  1, 2, 85, '2024-03-16', 'A'),
    		(3,  2, 1, 92, '2024-03-15', 'A'),
    		(4,  2, 3, 55, '2024-03-17', 'C'),
    		(5,  3, 2, 49, '2024-03-16', 'D'),
    		(6,  3, 4, 71, '2024-03-18', 'B'),
    		(7,  4, 1, 88, '2024-03-15', 'A'),
    		(8,  4, 6, 63, '2024-03-19', 'C'),
    		(9,  5, 5, 39, '2024-03-20', 'F'),
    		(10, 6, 9, 95, '2024-03-21', 'A');

---- Q11. -- Confirming query - inserted data per table============
--------- Perfect-------------

select * from students;
select * from subjects;
select * from exam_results;

---- Q12. -- Esther Akinyi moved from Nakuru to Nairobi-- UPDATE----
----------- UPDATED ----

update students
set city = 'Nairobi'
where student_id =5;

select *from students;


---Q13. -- Fixing marks in results_id 5 -- from 49-50--- TABLE OF FOCUS = exam_results----

update exam_results
set marks = 49
where result_id =5;

select * from exam_results;


---Q14 -- Removing exam result - result_id 9 after being cancelled. --- DELETE----

delete from exam_results
where result_id = 9;

select * from exam_results;

 ---======================SECTION C - Querying the Data (Filtering with WHERE)=================---

---Q15 -- finding 'Form 4 ' students----------
-----=== 3 students ======

select *
	from students
		where class ='Form 4';

---Q16. -- all subjects in the Sciences department -----
--- = 5 Departments ------
select *
	from subjects
		where department = 'Sciences';


---Q17. -- find all exam results where the marks are greater than or equal to 70-----
-------------- = 6 results found =---------------------

select *
	from exam_results
	where marks >=70;


---Q18. -- find all female students only. (Hint: gender = 'F')--------------
----------------- = 5 Female students ----===========
select *
	from students
	where gender = 'F';

---Q19. -- find all students who are in Form 3 AND from Nairobi - ---
------------------ = 3 students -- - ================
select *
	from students
	where class= 'Form 3' and city = 'Nairobi';

---Q20. -- find all students who are in Form 2 OR Form 4 ---------
------------------ = 6 students ----------------------
select * 
	from students
	where class = 'Form 2' or class = 'Form 4';


---================================ SECTION D - Range, Membership & Search Operators ================

-----Q21. -- all exam results where marks are between 50 and 80 (inclusive)----
---- 4 results found from student_id --- 1,2,3,& 4 -------

select *
from exam_results
where marks between 50 and 80;

---Q22. -- all exams that took place between 15th March 2024 and 18th March 2024-----
--- exam results table --- column - exam_date------
---- results found - result_id 1-7--------

select *
	from exam_results
	where exam_date between '2024-03-15' and '2024-03-18';

---Q23. -- to find all students who live in Nairobi, Mombasa, or Kisumu - use IN -----
--- IN is cleaner shothand for multiple OR condition-----------
--- result - 7 students found ----

select *
	from students
	where city in ('Nairobi', 'Mombasa', 'Kisumu');

---Q24. -- all students who are NOT in Form 2 or Form 3 - use NOT IN ------
---- result - 3 students found ------

select *
	from students
	where class not in ('Form 2', 'Form 3');

---Q25. -- all students whose first name starts with the letter 'A' or 'E' - use LIKE ---
---- result -  2 students found - Amona and Esther ------

select *
	from students
	where first_name like 'A%' or first_name like 'E%';

---Q26. -- all subjects whose subject name contains the word 'Studies'.----
--- Result - 2 subjects found - Computer and Business studies---------

select *
	from subjects
	where subject_name like '%Studies%';

---========================== SECTION E - COUNT ==================================

--- Q27. -- students currently in Form 3 -------
--- Result -- 4 students -----

select count(*) as students_form_3_students
	from students
	where class = 'Form 3';

---Q28. --- How many exam results have a mark of 70 or above- 
--- Result - 6 exam results --------

select count(*) as exam_results_above_70
	from  exam_results
	where marks >=70;

---==================== SECTION C - CASE WHEN ===============================---
--- Write a query using CASE WHEN to label each exam result with a grade description--
*/ Distinction' if marks >= 80
* 'Merit' if marks >= 60
* 'Pass' if marks >= 40
* 'Pass' if marks >= 40
* 'Fail' if marks below 40
*/'
------Call the new column performance----------

select result_id, student_id, subject_id,marks,
 case 
 	when marks >=80 then 'Distinction'
 	when marks >=60 then 'Merit'
 	when marks >=40 then 'Pass'
 	else 'Fail'
 end as performance
 from exam_results;

---Q30. - Write a query using CASE WHEN to label each student as:
*/ 'Senior' if they are in Form 3 or Form 4
* 'Junior' if they are in Form 2 or Form 1
*/

select student_id, first_name, last_name,
	case 
		when class ='Form 3' or class = 'Form 4' then 'Senior'
		when class = 'Form 2' or class = 'Form 1' then 'Junior'
	end as student_level 
	from students;
	
 --- ===========================================================================================================------


