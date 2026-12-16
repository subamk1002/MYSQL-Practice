#list all students enrolled in each course
       SELECT
         students.Name,
         courses.name AS course_name FROM enrollments
         JOIN students
         ON enrollments.student_id = students.StudentID
         JOIN courses
         ON enrollments.course_id = courses.id;
#Find top 3 students overall
     SELECT
         students.Name,
         AVG(enrollments.grade) AS average_grade
         FROM students
         JOIN enrollments
         ON students.StudentID = enrollments.student_id
         GROUP BY students.StudentID, students.Name
         ORDER BY average_grade DESC
         LIMIT 3;
#Find average grade per course

     SELECT
      courses.name AS course_name,
      AVG(enrollments.grade) AS average_grade
      FROM enrollments
      JOIN courses
      ON enrollments.course_id = courses.id
     GROUP BY courses.name;
     
#Count students who failed(grade<40)
  
     SELECT COUNT(DISTINCT student_id) AS failed_students
     FROM enrollments
     WHERE grade < 40;