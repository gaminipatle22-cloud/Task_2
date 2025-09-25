
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    job_title VARCHAR
);

CREATE TABLE training_sessions (
    session_id INT PRIMARY KEY,
    session_name VARCHAR,
    employee_id INT,
	Foreign key (employee_id) REFERENCES employees(employee_id),
    session_date DATE
);

CREATE TABLE certifications (
    cert_id INT PRIMARY KEY,
    cert_name VARCHAR,
    employee_id INT,
	foreign key (employee_id) REFERENCES employees(employee_id),
    expiry_date DATE
);

INSERT INTO employees (employee_id, first_name, last_name, job_title) VALUES
(501, 'Gamini', 'Patle', 'Senior Developer'),
(502, 'Radhikar', 'Umalkar', 'Project Manager'),
(503, 'Bhiwal', 'Pokar', 'HR Specialist'),
(504, 'Chaitanya', 'Mule', 'Financial Analyst'),
(505, 'Prateek', 'Ambone', 'Marketing Coordinator'),
(506, 'Harshita', 'Chaudhary', 'UX Designer'),
(507, 'Shubhangi', 'Sandel', 'IT Support Technician'),
(508, 'Mayank', 'Pashine', 'Data Scientist'),
(509, 'Mitanshu', 'Gopalani', 'Sales Representative'),
(510, 'Gauri', 'Verulkar', 'Legal Counsel');

INSERT INTO training_sessions (session_id, session_name, employee_id, session_date) VALUES
(801, 'Advanced PostgreSQL', 501, '2024-03-10'),
(802, 'Agile Methodology', 502, '2024-03-15'),
(803, 'Conflict Resolution', 503, '2024-04-01'),
(804, 'Budget Planning Workshop', 504, '2024-04-05'),
(805, 'Digital Marketing Trends', 505, '2024-04-12'),
(806, 'Figma Essentials', 506, '2024-05-01'),
(807, 'Cybersecurity Basics', 507, '2024-05-05'),
(808, 'Machine Learning Intro', 508, '2024-05-10'),
(809, 'Customer Engagement Skills', 509, '2024-05-15'),
(810, 'Corporate Law Updates', 510, '2024-06-01');

INSERT INTO certifications (cert_id, cert_name, employee_id, expiry_date) VALUES
(901, 'AWS Certified Developer', 501, '2027-01-30'),
(902, 'PMP', 502, '2026-11-20'),
(903, 'SHRM-CP', 503, '2028-02-15'),
(904, 'CFA Level 1', 504, '2027-05-01'),
(905, 'Google Ads Certified', 505, '2025-10-01'),
(906, 'Nielsen Norman UX', 506, '2026-08-01'),
(907, 'CompTIA A+', 507, '2025-12-31'),
(908, 'Microsoft Certified Data Scientist', 508, '2027-03-20'),
(909, 'Certified Sales Professional', 509, '2026-09-10'),
(910, 'Certified Compliance Officer', 510, '2028-04-01');

select * from employees;

select * from training_sessions;

select * from certifications;
