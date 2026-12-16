CREATE TABLE courses (id INTEGER PRIMARY KEY, name VARCHAR(50)); 
CREATE TABLE enrollments (
    ->   student_id INTEGER REFERENCES students(id),
    ->   course_id INTEGER REFERENCES courses(id),
    ->   grade INTEGER,
    ->   PRIMARY KEY (student_id, course_id)
    -> );