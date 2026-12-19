-- Query 1: List every enrollment with student name, course title, and completion percentage

SELECT students.name, courses.title, enrollments.completion_percentage
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.id
INNER JOIN courses ON enrollments.course_id = courses.id; 

-- Query 2: Students who passed at least one course

SELECT students.name, courses.title, students.email
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.id
INNER JOIN courses ON enrollments.course_id = courses.id
WHERE enrollments.passed = TRUE;


-- Query 3: Average completion percentage per instructor
SELECT courses.instructor_name, AVG(completion_percentage)
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.id
GROUP BY courses.instructor_name
ORDER BY AVG(completion_percentage) DESC;

-- Query 4: Students with no enrollments
SELECT students.name
FROM students
LEFT JOIN enrollments ON students.id = enrollments.student_id
WHERE enrollments.id IS NULL;

-- Query 5: Courses with no enrollments
SELECT courses.title
FROM courses
LEFT JOIN enrollments ON courses.id = enrollments.course_id
WHERE enrollments.id IS NULL;

-- Query 6: Students enrolled in more than one course
SELECT students.name, COUNT(enrollments.id)
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.id
GROUP BY students.id, students.name
HAVING COUNT(enrollments.id) > 1;

-- Query 7: Total revenue per category
SELECT courses.category, SUM(monthly_fee)
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.id
GROUP BY category;

-- Query 8: Number of students per instructor
SELECT courses.instructor_name, COUNT(DISTINCT student_id)
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.id
GROUP BY courses.instructor_name;

-- Query 9: Enrollments with nonexistent student IDs
SELECT enrollments.*
FROM enrollments
LEFT JOIN students ON enrollments.student_id = students.id
WHERE students.id IS NULL;

-- Query 10: Enrollments with missing courses
SELECT enrollments.*
FROM enrollments
LEFT JOIN courses ON enrollments.course_id = courses.id
WHERE courses.id IS NULL;