use physicswallah;

CREATE TABLE student_performance (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50),
    score INT,
    attendance INT,
    mentor varchar (50),
    join_date DATE,
    city VARCHAR(50)
);

drop table students;

INSERT INTO student_performance VALUES
(101, 'Aarav mehta', 'Data Science', 88, 92,'Dr. sharma', '2023-06-12', 'Mumbai'),
(102, 'riya singh', 'Data Science', 76, 85,'Dr. sharma', '2023-07-01', 'Delhi'),
(103, 'kabir khanna', 'Python', 91, 96,'Ms. nair', '2023-06-20', 'Mumbai'),
(104, 'Tanvi patel', 'SQL', 84, 89,'Mr iyer', '2023-05-30', 'Bengaluru'),
(105, 'Ayesha khan', 'Python', 67, 81,'Ms. nair', '2023-07-10', 'Hyderabad'),
(106, 'Dev sharma', ' SQL', 73, 78,'Mr iyer', '2023-05-28', 'Pune'),
(107, 'Arjun verma', 'Tableau', 55, 98,'Ms Kapoor', '2023-06-18', 'Delhi'),
(108, 'Meera Pillai', 'Tableau', 82, 87,'Ms Kapoor', '2023-06-18', 'Kochi'),
(109, 'Nikhil Rao', 'Data Science', 79, 82,'Dr. sharma', '2023-07-05', 'chennai'),
(110, 'Priya Dessai', 'SQL', 92, 94,'Mr iyer', '2023-05-27', 'Bengaluru'),
(111, 'Sidharth jain', 'Python', 85, 90,'Ms. nair', '2023-07-02', 'Mumbai'),
(112, 'Sneha kulkarni', 'Python', 74, 90,'Ms. Kapoor', '2023-06-10', 'Pune'),
(113, 'Rohan Gupta', 'SQL', 89, 91,'Ms. iyer', '2023-05-25', 'Delhi'),
(114, 'Ishita joshi', 'Data science', 93, 97,'Dr sharma', '2023-06-25', 'Bengaluru'),
(115, 'Yuvraj Rao', 'Python', 71, 84,'Ms. nair', '2023-07-12', 'Hyderabad');

use physicswallah;
select * from student_performance;

# Question 1 : Create a ranking of students based on score (highest first).

 select student_name, score ,
 rank() over (order by score desc) as Ranks 
 from student_performance;
 
 # Question 2 : Show each student's score and the previous student’s score (based on score order).

select student_name, score ,
 Lag(score) over (order by score desc) as Lag_score 
 from student_performance;
 
 # Question 3 : Convert all student names to uppercase and extract the month name from join_date.
 
 select upper(student_name) as Student_name,
 join_date,
 monthname(join_date) as join_month
 from student_performance;
 
# Question 4 : Show each student's name and the next student’s attendance (ordered by attendance).

select student_name,
 Lag(attendance) over (order by attendance desc) as Lag_attendance 
 from student_performance;
 
 # Question 5 : Assign students into 4 performance groups using NTILE().

select  student_name,score,
ntile(4) over (order by score desc) As performance
from student_performance;

# Question 6 : For each course, assign a row number based on attendance (highest first)

select student_name, course, score, attendance,
row_number() over (partition by course order by attendance) as attendance_rank
from student_performance;

# Question 7 : Calculate the number of days each student has been enrolled (from join_date to today).(Assume current date = '2025-01-01')

select student_name,
datediff('2025-01-01', join_date) days
from student_performance;

# Question 8 : Format join_date as “Month Year” (e.g., “June 2023”).

select student_name,
date_format(join_date, '%M,%Y') as Join_month_year
from student_performance;

#Question 9 : Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.

select student_name,
replace(city, 'Mumbai', ' Mum') as display_city
from student_performance;

# Question 10 : For each course, find the highest score using FIRST_VALUE().
 
 select student_name,course,score,
 first_value(score) over (partition by course order by score desc) as highest_score
 from student_performance;
