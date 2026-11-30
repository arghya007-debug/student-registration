CREATE DATABASE student_reg_db;
\c student_reg_db

CREATE TABLE departments (
    id            SERIAL PRIMARY KEY,
    dept_code     VARCHAR(15)   NOT NULL UNIQUE,
    dept_name     VARCHAR(100)  NOT NULL UNIQUE,
    semester_fee  NUMERIC(10,2) NOT NULL CHECK (semester_fee > 0),
    total_seats   INT           NOT NULL CHECK (total_seats >= 0)
);

CREATE TABLE students (
    id               SERIAL PRIMARY KEY,
    registration_id  VARCHAR(25)   NOT NULL UNIQUE,
    full_name        VARCHAR(100)  NOT NULL,
    gender           VARCHAR(15)   NOT NULL,
    dob              DATE          NOT NULL,
    email            VARCHAR(100)  NOT NULL UNIQUE,
    phone            VARCHAR(15)   NOT NULL,
    address          TEXT          NOT NULL,
    prev_percentage  NUMERIC(5,2)  NOT NULL CHECK (prev_percentage >= 0 AND prev_percentage <= 100),
    semester         INT           NOT NULL CHECK (semester BETWEEN 1 AND 8),
    department_id    INT           NOT NULL REFERENCES departments(id),
    total_fee        NUMERIC(12,2) NOT NULL CHECK (total_fee >= 0),
    reg_status       VARCHAR(20)   NOT NULL DEFAULT 'REGISTERED'
                     CHECK (reg_status IN ('REGISTERED', 'CANCELLED')),
    registered_at    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments
    (dept_code, dept_name, semester_fee, total_seats)
VALUES
    ('IT',  'B.Tech Information Technology', 75000.00, 180),
    ('CSE', 'B.Tech Computer Science & Engineering', 80000.00, 120),
    ('ECE', 'B.Tech Electronics & Communication Engineering', 70000.00, 100);
