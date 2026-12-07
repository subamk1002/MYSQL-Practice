mysql> CREATE DATABASE StudentManagement;
Query OK, 1 row affected (0.03 sec)

mysql> USE StudentManagement;
Database changed
mysql>
mysql> CREATE TABLE students (
    ->     StudentID INT PRIMARY KEY AUTO_INCREMENT,
    ->     Name VARCHAR(50),
    ->     Gender VARCHAR(10),
    ->     Age INT,
    ->     Grade VARCHAR(2),
    ->     MathScore INT,
    ->     ScienceScore INT,
    ->     EnglishScore INT
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> DESCRIBE students;
+--------------+-------------+------+-----+---------+----------------+
| Field        | Type        | Null | Key | Default | Extra          |
+--------------+-------------+------+-----+---------+----------------+
| StudentID    | int         | NO   | PRI | NULL    | auto_increment |
| Name         | varchar(50) | YES  |     | NULL    |                |
| Gender       | varchar(10) | YES  |     | NULL    |                |
| Age          | int         | YES  |     | NULL    |                |
| Grade        | varchar(2)  | YES  |     | NULL    |                |
| MathScore    | int         | YES  |     | NULL    |                |
| ScienceScore | int         | YES  |     | NULL    |                |
| EnglishScore | int         | YES  |     | NULL    |                |
+--------------+-------------+------+-----+---------+----------------+
8 rows in set (0.01 sec)











