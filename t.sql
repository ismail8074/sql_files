use test;

CREATE TABLE student (
    student_id   INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    email        VARCHAR(100) UNIQUE NOT NULL,
    dob          DATE NOT NULL,
    status       VARCHAR(10) DEFAULT 'ACTIVE'
);

INSERT INTO student
(student_id, student_name, email, dob, status)
VALUES
(101, 'Arjun', 'arjun@gmail.com', '2000-05-12', 'ACTIVE'),
(102, 'Meena', 'meena@gmail.com', '1999-11-20', 'ACTIVE'),
(103, 'Ravi',  'ravi@gmail.com',  '2001-02-10', 'ACTIVE'),
(104, 'Sita',  'sita@gmail.com',  '1998-07-25', 'INACTIVE');

CREATE TABLE course (
    course_id   VARCHAR(5) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    fee         INT NOT NULL,
    duration    VARCHAR(20) NOT NULL
);

INSERT INTO course VALUES
('C01', 'Python', 15000, '3 Months'),
('C02', 'SQL',    8000,  '1 Month'),
('C03', 'AWS',    25000, '4 Months');

CREATE TABLE enrollment (
    enroll_id    INT PRIMARY KEY,
    student_id   INT NOT NULL,
    course_id    VARCHAR(5) NOT NULL,
    enroll_date  DATE NOT NULL,
    status       VARCHAR(15) DEFAULT 'ACTIVE',

    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id)
        REFERENCES student(student_id),

    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id)
        REFERENCES course(course_id)
);

INSERT INTO enrollment VALUES
(1, 101, 'C01', '2024-01-10', 'ACTIVE'),
(2, 102, 'C02', '2024-01-15', 'ACTIVE'),
(3, 103, 'C01', '2024-02-01', 'COMPLETED'),
(4, 101, 'C03', '2024-03-05', 'ACTIVE');





