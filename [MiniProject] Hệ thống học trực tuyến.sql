CREATE DATABASE elearning;
USE elearning;

CREATE TABLE Student(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(255) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE Teacher(
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE Course(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(255) NOT NULL,
    course_description TEXT,
    course_session INT CHECK(course_session >= 1),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE DEFAULT (CURDATE()),
    UNIQUE(student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score(
    score_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE(student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (student_name, dob, email) VALUES
('Nguyen Van A', '2003-05-10', 'a@gmail.com'),
('Tran Thi B', '2002-08-20', 'b@gmail.com'),
('Le Van C', '2003-01-15', 'c@gmail.com'),
('Pham Thi D', '2002-12-01', 'd@gmail.com'),
('Hoang Van E', '2003-07-22', 'e@gmail.com');

INSERT INTO Teacher (teacher_name, email) VALUES
('Nguyen Van X', 'x@gmail.com'),
('Tran Thi Y', 'y@gmail.com'),
('Le Van Z', 'z@gmail.com'),
('Pham Van K', 'k@gmail.com'),
('Hoang Thi M', 'm@gmail.com');

INSERT INTO Course (course_name, course_description, course_session, teacher_id) VALUES
('SQL Basics', 'Học SQL cơ bản', 20, 1),
('Python', 'Lập trình Python', 25, 2),
('Web Dev', 'HTML CSS JS', 30, 3),
('Java', 'Lập trình Java', 28, 4),
('Data Analysis', 'Phân tích dữ liệu', 22, 5);

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-01-01'),
(1, 2, '2025-01-02'),
(2, 1, '2025-01-03'),
(3, 3, '2025-01-04'),
(4, 4, '2025-01-05');

INSERT INTO Score (student_id, course_id, mid_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 8.0, 9.0),
(2, 1, 6.5, 7.0),
(3, 3, 9.0, 9.5),
(4, 4, 5.5, 6.0);

UPDATE Student
SET email = 'new_a@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET course_description = 'Khóa học SQL nâng cao'
WHERE course_id = 1;

UPDATE Score
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 4;

DELETE FROM Score
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Score;