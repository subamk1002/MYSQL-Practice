#Show all student details
 SELECT * FROM students;

#Average score in each subject
SELECT AVG(MathScore) FROM students;
SELECT AVG(ScienceScore) FROM students;
SELECT AVG(EnglishScore) FROM students;

#Top performer (highest total score)
 SELECT *, (MathScore + ScienceScore + EnglishScore) AS TotalScore
     FROM students
     ORDER BY TotalScore DESC
     LIMIT 1;

#Count students per grade
 SELECT Grade, COUNT(*)
     FROM students
     GROUP BY Grade;

#Avg score by gender
 SELECT Gender,
           AVG(MathScore) AS AverageMaths,
           AVG(ScienceScore) AS AverageScience,
           AVG(EnglishScore) AS AverageEnglish
           FROM students
           GROUP BY Gender;

#student with math>80
    SELECT * FROM students
       WHERE MathScore > 80;

#update a student's grade

  UPDATE students SET Grade = 'A' WHERE Name = 'Jagan';
  SELECT * FROM students WHERE Name = 'Jagan';
