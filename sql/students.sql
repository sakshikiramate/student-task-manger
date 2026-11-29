
create database student_task_manager1;

use student_task_manager1;

create table students
(
    std_id int primary key auto_increment,
    first_name varchar(100),
    last_name varchar(100),
    gender varchar(20),
    mob_no varchar(50),
    email varchar(50),
    course_name varchar(100),
    adm_date date
);

insert into students
(
    first_name,
    last_name,
    gender,
    mob_no,
    email,
    course_name,
    adm_date
)
values
(
    'Sakshi',
    'Kiramate',
    'Female',
    '4348434474',
    'sakshikirmte@gmail.com',
    'Python',
    curdate()
);

select * from students;

insert into students
(
    first_name,
    last_name,
    gender,
    mob_no,
    email,
    course_name,
    adm_date
)
values
(
    'niraj',
    'Adari',
    'Male',
    '8287434474',
    'Niraj@gmail.com',
    'Python',
    curdate()
);

select * from students;

CREATE TABLE attendance
(
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    std_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    remark TEXT,

    FOREIGN KEY (std_id)
    REFERENCES students(std_id)
);

create table tasks
(
    task_id int auto_increment primary key,
    task_name varchar(100) not null,
    due_date date,
    maximum_marks int not null default 100,
    task_description text
);

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(std_id),

    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

describe student_tasks;

SELECT * FROM student_tasks;


-- Insert Tasks

INSERT INTO tasks
(
    task_name,
    due_date,
    maximum_marks,
    task_description
)
VALUES
(
    'Python Assignment',
    '2026-12-01',
    100,
    'Python Basics'
),
(
    'SQL Assignment',
    '2026-12-05',
    100,
    'SQL Queries'
);


-- Insert Student Task Records

INSERT INTO student_tasks 
(
    student_id,
    task_id,
    marks_obtained,
    submission_date,
    submission_status,
    remarks
)
VALUES
(1, 1, 85, CURDATE(), 'Submitted', 'Good'),
(1, 2, 90, CURDATE(), 'Submitted', 'Excellent'),
(2, 1, 75, CURDATE(), 'Submitted', 'Good');


-- Student Performance Report

SELECT
    students.std_id AS student_id,
    students.first_name,
    students.last_name,
    students.course_name,
    COUNT(DISTINCT student_tasks.task_id) AS total_tasks,
    COALESCE(SUM(student_tasks.marks_obtained), 0) AS total_marks,
    AVG(student_tasks.marks_obtained) AS average_marks,
    COUNT(
        DISTINCT CASE
            WHEN student_tasks.submission_status = 'Submitted'
            THEN student_tasks.task_id
        END
    ) AS submitted_tasks

FROM students

LEFT JOIN student_tasks
    ON students.std_id = student_tasks.student_id

LEFT JOIN tasks
    ON student_tasks.task_id = tasks.task_id

GROUP BY
    students.std_id,
    students.first_name,
    students.last_name,
    students.course_name

ORDER BY students.std_id DESC


create database student_task_manager1;

use student_task_manager1;

create table students
(
    std_id int primary key auto_increment,
    first_name varchar(100),
    last_name varchar(100),
    gender varchar(20),
    mob_no varchar(50),
    email varchar(50),
    course_name varchar(100),
    adm_date date
);

insert into students
(
    first_name,
    last_name,
    gender,
    mob_no,
    email,
    course_name,
    adm_date
)
values
(
    'Sakshi',
    'Kiramate',
    'Female',
    '4348434474',
    'sakshikirmte@gmail.com',
    'Python',
    curdate()
);

select * from students;

insert into students
(
    first_name,
    last_name,
    gender,
    mob_no,
    email,
    course_name,
    adm_date
)
values
(
    'niraj',
    'Adari',
    'Male',
    '8287434474',
    'Niraj@gmail.com',
    'Python',
    curdate()
);

select * from students;

CREATE TABLE attendance
(
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    std_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    remark TEXT,

    FOREIGN KEY (std_id)
    REFERENCES students(std_id)
);

create table tasks
(
    task_id int auto_increment primary key,
    task_name varchar(100) not null,
    due_date date,
    maximum_marks int not null default 100,
    task_description text
);

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(std_id),

    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

describe student_tasks;

SELECT * FROM student_tasks;


-- Insert Tasks

INSERT INTO tasks
(
    task_name,
    due_date,
    maximum_marks,
    task_description
)
VALUES
(
    'Python Assignment',
    '2026-12-01',
    100,
    'Python Basics'
),
(
    'SQL Assignment',
    '2026-12-05',
    100,
    'SQL Queries'
);


-- Insert Student Task Records

INSERT INTO student_tasks 
(
    student_id,
    task_id,
    marks_obtained,
    submission_date,
    submission_status,
    remarks
)
VALUES
(1, 1, 85, CURDATE(), 'Submitted', 'Good'),
(1, 2, 90, CURDATE(), 'Submitted', 'Excellent'),
(2, 1, 75, CURDATE(), 'Submitted', 'Good');


-- Student Performance Report

SELECT
    students.std_id AS student_id,
    students.first_name,
    students.last_name,
    students.course_name,
    COUNT(DISTINCT student_tasks.task_id) AS total_tasks,
    COALESCE(SUM(student_tasks.marks_obtained), 0) AS total_marks,
    AVG(student_tasks.marks_obtained) AS average_marks,
    COUNT(
        DISTINCT CASE
            WHEN student_tasks.submission_status = 'Submitted'
            THEN student_tasks.task_id
        END
    ) AS submitted_tasks

FROM students

LEFT JOIN student_tasks
    ON students.std_id = student_tasks.student_id

LEFT JOIN tasks
    ON student_tasks.task_id = tasks.task_id

GROUP BY
    students.std_id,
    students.first_name,
    students.last_name,
    students.course_name

ORDER BY students.std_id DESC;

CREATE TABLE users
(
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);


INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
(
    'admin',
    'admin123',
    'Administrator'
);

SELECT * FROM students;


INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
(
    'admin',
    'admin123',
    'Administrator'
);

SELECT * FROM students;

SELECT * FROM users;