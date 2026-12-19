# EduTrack Data Audit — Related Tables

## Query 1: Enrollment Details

The query returned 16 enrollments, displaying the student name, course title, and completion percentage for each enrollment.

## Query 2: Students Who Passed

The query returned 6 passed enrollments across 4 students.

- Emily Watson: Intro to Python
- Klaus Weber: Intro to Python, Data Analysis with SQL
- Marco Rossi: Advanced Python, Intro to Python
- Priya Sharma: Digital Marketing 101

## Query 3: Average Completion per Instructor

The query returned 4 instructor groups, ordered from highest to lowest average completion percentage.

- Marta López: 66.14%
- Carlos Vega: 40.00%
- Lucia Prades: 36.50%
- Pending assignment: 0.00%

Marta López has the highest average completion percentage.

## Query 4: Students With No Enrollments

The query returned 1 student: Giulia Romano.
She is registered but has not enrolled in any courses.

## Query 5: Courses With No Enrollments

The query returned 1 course: Email Campaigns.

## Query 6: Students Enrolled in Multiple Courses

The query returned 7 students enrolled in more than one course.

- Lucia Fernandes: 3 courses
- Yuki Nakamura: 2 courses
- Marco Rossi: 2 courses
- Pierre Dubois: 2 courses
- Klaus Weber: 2 courses
- Priya Sharma: 2 courses
- Emily Watson: 3 courses

Lucia Fernandes and Emily Watson have the most enrollments.

## Query 7: Total Revenue per Category

The query returned 4 categories using the actual
monthly course prices.

- Marketing: $59.98
- Programming: $409.93
- Design: $169.96
- Data: $179.97

Programming generates the highest monthly revenue.
Total monthly revenue is $819.84.

## Query 8: Number of Students per Instructor

The query returned 4 instructor groups.

- Carlos Vega: 3 students
- Lucia Prades: 2 students
- Marta López: 6 students
- Pending assignment: 2 students

Marta López has the most unique students.
Two students are enrolled in courses without an assigned instructor.

## Query 9: Enrollments With Missing Students

The query returned 0 rows. This means every enrollment is connected to a student that exists in the database. No missing students were found.

## Query 10: Enrollments With Missing Courses

The query returned 0 rows. This means every enrollment is connected to a course that exists in the database. No missing courses were found.