mysql> INSERT INTO students
    -> (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
    -> VALUES
    -> ('Praveena','Female',20,'A',94,92,89),
    -> ('Hari','Male',20,'A',95,86,91),
    -> ('Ayaan','Male',23,'A',97,81,70),
    -> ('Kavya','Female',19,'B',67,78,73),
    -> ('Yogesh','Male',21,'B',71,74,67),
    -> ('Jagan','Male',20,'C',55,61,57),
    -> ('Dhanya','Female',21,'A',89,91,92),
    -> ('Varsha','Female',20,'B',75,79,81),
    -> ('Tara','Female',21,'A',89,90,88),
    -> ('Maha','Female',20,'B',78,80,75);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0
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

 
