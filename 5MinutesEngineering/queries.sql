-- Q1 fetch all students
SELECT * FROM Students;

-- Q2 show only name and dept
SELECT name, dept
FROM Students;

-- Q3 show distinct departments
SELECT distinct dept FROM Students

-- Q4 studs older than 20
SELECT * FROM Students
WHERE age > 20;

-- Q5 studs from mumbai
SELECT * FROM Students
WHERE city = 'Mumbai';

-- Q6 studs marks > 80
SELECT * FROM Students
WHERE marks > 80;

-- Q7 studs WHOSE name start with A
SELECT  * FROM Students
WHERE name LIKE 'A%';

-- Q8 studs age bw 18 and 22
SELECT * FROM Students
WHERE age BETWEEN 18 AND 22;

-- Q9 studs from it or cse dept
SELECT * FROM Students
WHERE dept IN ('IT', 'CSE');

-- Q10 sort studs marks desc order
SELECT * FROM Students
ORDER BY marks DESC;

-- Q11 top 10 highest scoring stuents
SELECT * FROM Students
ORDER BY marks DESC
LIMIT 10;

-- Q12 students whose attendance is below 60
SELECT * FROM Students
WHERE attendance < 60;

-- Q13 studs not from delhi
SELECT * FROM Students
WHERE city <> 'Delhi';

-- Q14 studs admitted after 2022
SELECT * FROM Students
WHERE admission_date >= '2023-01-01';

-- Q15 studs marks bw 70 and 90
SELECT * FROM Students
WHERE marks BETWEEN 70 AND 90;

--Q16 STUDS whose name ends with a
SELECT * FROM Students
WHERE name LIKE '%a';

-- Q17 studs whose FEE_PAID is null
SELECT * FROM Students
WHERE FEE_PAID IS NULL;

-- Q18 studs whose attendance above 90 and marks above 75
SELECT * FROM Students
WHERE attendance > 90 AND marks > 75;

-- Q19 studs order by dept and than marks
SELECT * FROM Students
ORDER BY dept, marks DESC;

-- Q20 fetch only first 5 records
SELECT * FROM Students
LIMIT 5;

-- Q21 count total studs
SELECT COUNT(*) FROM Students

-- Q22 AVG MARKS FO ALL STUDS
SELECT AVG(marks) AS avg_marks
FROM Students;

-- Q23 max marks from students
SELECT MAX(marks) AS max_marks
FROM Students;

-- Q24 MIN marks from studs
SELECT MIN(marks) AS min_marks
FROM Students;

-- Q24 total FEES collected
SELECT * FROM SUM(fees) AS total_fees
FROM Students;

-- Q25 no of studs in each dept
SELECT COUNT(*) AS no_of_studs, dept
FROM Students
GROUP BY dept;

-- Q26 avg marks pre dept
SELECT dept, AVG(marks) AS avg_marks
FROM Students
GROUP BY dept;

-- Q27 dept having more than 50 studs
SELECT dept, COUNT(*) AS total_studs
FROM Students
GROUP BY dept
HAVING COUNT(*) > 50;

-- Q28 cities where avg marks > 75
SELECT cities, AVG(marks) AS avg_marks
FROM Students
GROUP BY cities
HAVING AVG(marks) > 75;

-- Q29 HIGHEST MARKS IN EACH DEPT
SELECT dept, MAX(marks) AS max_marks
FROM Students
GROUP BY dept;

-- Q30 ADD coLumN grade using case
SELECT name, CASE 
                 WHEN marks >= 90 THEN 'A'
                 WHEN marks >= 75 THEN 'B'
                 WHEN marks >= 60 THEN 'C'
                 ELSE 'D'
                 END AS grade 
FROM students;

-- Q31 studs who paid more than avg fees
SELECT * FROM Students
WHERE fee > (
    SELECT AVG(fee)
    FROM Students
);

-- Q32 studs whose marks above dept avg marks
SELECT * FROM Students s!
WHERE s1.marks > (
    SELECT AVG(s2marks)
    FROM Students s2
    WHERE s2.dept = s1.dept
);

-- Q33 sec highest marks
SELECT MAX(marks)
FROM Students
WHERE marks < (
    SELECT MAX(marks)
    FROM Students
);

-- Q34 top 3 studs by marks
SELECT * FROM Students
ORDER BY marks
LIMIT 3;

-- Q35 studs with duplicate names
SELECT name, COUNT(*) 
FROM Students
GROUP BY name
HAVING COUNT(*) > 1;

-- Q36 studs admitted in last 30 days
SELECT * FROM Students
WHERE admission_date >= CURDATE() - INTERVAL 30 DAY;
-- INTERVAL 30 DAY: Represents a time duration of 30 days.

-- Q37 SHOW MARKS CATEGORY
SELECT name, CASE
                 WHEN marks >= 80 THEN 'High'
                 WHEN marks >= 50 THEN 'Medium'
                 ELSE 'Low'
                 END AS CATEGORY
FROM Students;

-- Q38 studs whose attendance is above overall avg
SELECT * FROM Students 
WHERE attendance > (
    SELECT AVG(attendance)
    FROM Students
);

-- Q39 dept with highest avg marks
SELECT dept, AVG(marks) AS avg_marks
FROM Students
GROUP BY dept
ORDER BY avg_marks 
DESC LIMIT 1;

-- Q40 fetch lastest admiited student
SELECT * FROM Students
ORDER BY admission_date DESC LIMIT 1;

-- Q41 stud whose name length is greater than 5
SELECT * FROM Students
WHERE LENGTH(name) > 5;

-- Q42 replace null fees with 0
SELECT name, IFNULL(fee, 0) FROM Students;

-- Q43 STUDS WHOSE CITY STARTS WITH M
SELECT name, city
FROM Students
WHERE city LIKE 'M%';

-- Q44 studs mars is even
SELECT * FROM students
WHERE marks % 2 = 0;

-- Q45 SELECT STUDS WITH HGHEST ATTENDANCE
SELECT * FROM Students
WHERE attendance = (
    SELECT MAX(attendance)
    FROM Students
);

-- Q48 studs with aboVe averall avg marks
SELECT * FROM Students
WHERE marks > (
    SELECT AVG(marks)
    FROM Students
);

-- Q49 count male and female students sep
SELECT gender, COUNT(*)
FROM Students
GROUP BY gender;

-- Q50 dept sorted by students count desc
SELECT dept, COUNT(*) cnt FROM Students
GROUP BY dept
ORDER BY cnt DESC;