
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    date_of_birth DATE
);

CREATE TABLE courses (
    course_id VARCHAR PRIMARY KEY,
    course_name VARCHAR ,
    credits INT,
    department VARCHAR
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
	student_id INT,
	Foreign key (student_id) REFERENCES students(student_id),
	course_id VARCHAR,
	Foreign key (course_id) REFERENCES courses(course_id),
    enrollment_date DATE
);

INSERT INTO students (student_id, first_name, last_name, date_of_birth) VALUES
(1, 'Gamini', 'Patle', '2003-02-02'),
(2, 'Shubhangi', 'Sandel', '2003-11-21'),
(3, 'Radhika', 'Umalkar', '2003-08-11'),
(4, 'Gauri', 'Verulkar', '2003-09-02'),
(5, 'Chaitanya', 'Mule', '2005-02-13'),
(6, 'Bhiwal', 'Pokar', '2003-11-26'),
(7, 'Prateek', 'Ambone', '2002-04-24'),
(8, 'Mayank', 'Pashine', '2003-10-19'),
(9, 'Likesh', 'Patle', '2005-08-25'),
(10, 'Harshita', 'Chaudhary', '2004-12-29');

INSERT INTO courses (course_id, course_name, credits, department) VALUES
('DA101', 'Data Analytics', 3, 'Management'),
('CS201', 'Introduction to Computer Science', 4, 'Computer Science'),
('HR110', 'Human Resourse', 4, 'Management'),
('CHEM105', 'General Chemistry', 4, 'Technology'),
('DA102', 'Data Analytics', 3, 'Management'),
('FI101', 'Finance', 3, 'Management'),
('FI150', 'Finance', 3, 'Management'),
('MR200', 'Marketing', 3, 'Management'),
('AIDS101', 'Artificial intelligence and Data Science', 4, 'Technology'),
('HR201', 'Human Resourse', 3, 'Management');

INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(101, 1, 'DA101', '2025-09-01'),
(102, 2, 'CS201', '2025-09-01'),
(103, 3, 'HR110', '2025-09-02'),
(104, 4, 'CHEM105', '2025-09-02'),
(105, 5, 'DA102', '2025-09-03'),
(106, 6, 'FI101', '2025-09-03'),
(107, 7, 'FI150', '2025-09-04'),
(108, 8, 'MR200', '2025-09-04'),
(109, 9, 'AIDS101', '2025-09-05'),
(110, 10, 'HR201', '2025-09-05');

select * from students;

select * from courses;

select * from enrollments;