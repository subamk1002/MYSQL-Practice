**Student Management System – SQL Query Report**

1. Display All Student Details
Query: SELECT * FROM students;
Result & Explanation: Displays all 10 student records with their personal details, grades and subject scores.

2. Average Mathematics Score
Query: SELECT AVG(MathScore) FROM students;
Result & Explanation: The average Mathematics score is 81.00. This shows the overall Mathematics performance of students.

3. Average Science Score
Query: SELECT AVG(ScienceScore) FROM students;
Result & Explanation: The average Science score is 81.20. This represents the overall performance in Science.

4. Average English Score
Query: SELECT AVG(EnglishScore) FROM students;
Result & Explanation: The average English score is 78.30. This indicates the overall English performance of students.

5. Top Performer in Mathematics
Query: SELECT * FROM students ORDER BY MathScore DESC LIMIT 1;
Result & Explanation: Ayaan secured the highest Mathematics score of 97 among all students.

6. Top Performer in English
Query: SELECT * FROM students ORDER BY EnglishScore DESC LIMIT 1;
Result & Explanation: Dhanya secured the highest English score of 92 among all students.

7. Top Performer in Science
Query: SELECT * FROM students ORDER BY ScienceScore DESC LIMIT 1;
Result & Explanation: Praveena secured the highest Science score of 92 among all students.

8. Count Students Per Grade
Query: SELECT Grade, COUNT(*) AS TotalStudents FROM students GROUP BY Grade;
Result & Explanation: The output shows 6 students in Grade A and 4 students in Grade B, grouped according to their grades.

9. Average Scores By Gender
Query: SELECT Gender, AVG(MathScore), AVG(ScienceScore), AVG(EnglishScore) FROM students GROUP BY Gender;
Result & Explanation: Female students scored averages of 82, 85 and 83 in Mathematics, Science and English. Male students scored 79.5, 75.5 and 71.25 respectively.

10. Students With Mathematics Score Above 80
Query: SELECT * FROM students WHERE MathScore > 80;
Result & Explanation: The query displays 5 students who scored more than 80 marks in Mathematics.

11.Update a Student's Grade
Query: UPDATE students SET Grade = 'A' WHERE Name = 'Jagan';
Result & Explanation: Jagan's grade was already A, so 1 row matched but 0 rows were changed. The SELECT query confirms his updated/current grade is A.
