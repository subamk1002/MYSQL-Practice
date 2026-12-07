#Database Creation
CREATE DATABASE StudentManagement;
#Table creation
 CREATE TABLE students (
    ->     StudentID INT PRIMARY KEY AUTO_INCREMENT,
    ->     Name VARCHAR(50),
    ->     Gender VARCHAR(10),
    ->     Age INT,
    ->     Grade VARCHAR(2),
    ->     MathScore INT,
    ->     ScienceScore INT,
    ->     EnglishScore INT
    -> );
DESCRIBE students;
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












