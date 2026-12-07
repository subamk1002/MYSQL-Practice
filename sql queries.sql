#Show all student details

mysql> SELECT * FROM students;
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name     | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
|         1 | Praveena | Female |   20 | A     |        94 |           92 |           89 |
|         2 | Hari     | Male   |   20 | A     |        95 |           86 |           91 |
|         3 | Ayaan    | Male   |   23 | A     |        97 |           81 |           70 |
|         4 | Kavya    | Female |   19 | B     |        67 |           78 |           73 |
|         5 | Yogesh   | Male   |   21 | B     |        71 |           74 |           67 |
|         6 | Jagan    | Male   |   20 | C     |        55 |           61 |           57 |
|         7 | Dhanya   | Female |   21 | A     |        89 |           91 |           92 |
|         8 | Varsha   | Female |   20 | B     |        75 |           79 |           81 |
|         9 | Tara     | Female |   21 | A     |        89 |           90 |           88 |
|        10 | Maha     | Female |   20 | B     |        78 |           80 |           75 |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
10 rows in set (0.00 sec)

#Average score in each subject

mysql> SELECT AVG(MathScore)
    -> FROM students;
+----------------+
| AVG(MathScore) |
+----------------+
|        81.0000 |
+----------------+
1 row in set (0.00 sec)

mysql> SELECT AVG(ScienceScore)
    -> FROM students;
+-------------------+
| AVG(ScienceScore) |
+-------------------+
|           81.2000 |
+-------------------+
1 row in set (0.00 sec)

mysql> SELECT AVG(EnglishScore)
    -> FROM students;
+-------------------+
| AVG(EnglishScore) |
+-------------------+
|           78.3000 |
+-------------------+
1 row in set (0.00 sec)

#Top performer (highest total score)

mysql> SELECT *
    -> FROM students
    -> ORDER BY MathScore DESC
    -> LIMIT 1;
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name  | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
|         3 | Ayaan | Male   |   23 | A     |        97 |           81 |           70 |
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM students ORDER BY EnglishScore DESC LIMIT 1;
+-----------+--------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name   | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+--------+--------+------+-------+-----------+--------------+--------------+
|         7 | Dhanya | Female |   21 | A     |        89 |           91 |           92 |
+-----------+--------+--------+------+-------+-----------+--------------+--------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM students ORDER BY ScienceScore DESC LIMIT 1;
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name     | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
|         1 | Praveena | Female |   20 | A     |        94 |           92 |           89 |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
1 row in set (0.00 sec)

#Count students per grade

mysql> SELECT Grade, COUNT(*) AS TotalStudents
    -> FROM students
    -> GROUP BY Grade;
+-------+---------------+
| Grade | TotalStudents |
+-------+---------------+
| A     |             6 |
| B     |             4 |
+-------+---------------+
2 rows in set (0.00 sec)

#Avg score by gender

mysql> SELECT Gender,
    ->        AVG(MathScore) AS AverageMaths,
    ->        AVG(ScienceScore) AS AverageScience,
    ->        AVG(EnglishScore) AS AverageEnglish
    -> FROM students
    -> GROUP BY Gender;
+--------+--------------+----------------+----------------+
| Gender | AverageMaths | AverageScience | AverageEnglish |
+--------+--------------+----------------+----------------+
| Female |      82.0000 |        85.0000 |        83.0000 |
| Male   |      79.5000 |        75.5000 |        71.2500 |
+--------+--------------+----------------+----------------+
2 rows in set (0.03 sec)

#student with math>80

mysql> SELECT *
    -> FROM students
    -> WHERE MathScore > 80;
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name     | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
|         1 | Praveena | Female |   20 | A     |        94 |           92 |           89 |
|         2 | Hari     | Male   |   20 | A     |        95 |           86 |           91 |
|         3 | Ayaan    | Male   |   23 | A     |        97 |           81 |           70 |
|         7 | Dhanya   | Female |   21 | A     |        89 |           91 |           92 |
|         9 | Tara     | Female |   21 | A     |        89 |           90 |           88 |
+-----------+----------+--------+------+-------+-----------+--------------+--------------+
5 rows in set (0.00 sec)

#update a student's grade

mysql> UPDATE students SET Grade = 'A' WHERE Name = 'Jagan';
Query OK, 0 rows affected (0.00 sec)
Rows matched: 1  Changed: 0  Warnings: 0

mysql> SELECT * FROM students WHERE Name = 'Jagan';
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
| StudentID | Name  | Gender | Age  | Grade | MathScore | ScienceScore | EnglishScore |
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
|         6 | Jagan | Male   |   20 | A     |        55 |           61 |           57 |
+-----------+-------+--------+------+-------+-----------+--------------+--------------+
1 row in set (0.00 sec)