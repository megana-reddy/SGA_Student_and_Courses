-- Create Database
CREATE DATABASE IF NOT EXISTS student_db;

-- Use Database
USE student_db;

-- Create Course Table
CREATE TABLE IF NOT EXISTS course (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description VARCHAR(255)
);

-- Create Student Table
CREATE TABLE IF NOT EXISTS student (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    course_id BIGINT,
    CONSTRAINT fk_course
        FOREIGN KEY (course_id)
        REFERENCES course(id)
        ON DELETE SET NULL
);

-- Insert Courses
INSERT INTO course (id, title, description) VALUES (1, 'Computer Science', 'CS Department');
INSERT INTO course (id, title, description) VALUES (2, 'Mathematics', 'Math Department');
INSERT INTO course (id, title, description) VALUES (3, 'Physics', 'Physics Department');
INSERT INTO course (id, title, description) VALUES (4, 'Chemistry', 'Chemistry Department');
INSERT INTO course (id, title, description) VALUES (5, 'Biology', 'Biology Department');
INSERT INTO course (id, title, description) VALUES (6, 'History', 'History Department');
INSERT INTO course (id, title, description) VALUES (7, 'English', 'English Department');
INSERT INTO course (id, title, description) VALUES (8, 'Art', 'Art Department');
INSERT INTO course (id, title, description) VALUES (9, 'Music', 'Music Department');
INSERT INTO course (id, title, description) VALUES (10, 'Economics', 'Economics Department');

-- Insert Students
INSERT INTO student (id, name, email, course_id) VALUES (1, 'Alice Smith', 'alice@example.com', 1);
INSERT INTO student (id, name, email, course_id) VALUES (2, 'Bob Jones', 'bob@example.com', 2);
INSERT INTO student (id, name, email, course_id) VALUES (3, 'Charlie Brown', 'charlie@example.com', 3);
INSERT INTO student (id, name, email, course_id) VALUES (4, 'David Lee', 'david@example.com', 4);
INSERT INTO student (id, name, email, course_id) VALUES (5, 'Eve White', 'eve@example.com', 5);
INSERT INTO student (id, name, email, course_id) VALUES (6, 'Frank Black', 'frank@example.com', 6);
INSERT INTO student (id, name, email, course_id) VALUES (7, 'Grace Green', 'grace@example.com', 7);
INSERT INTO student (id, name, email, course_id) VALUES (8, 'Henry King', 'henry@example.com', 8);
INSERT INTO student (id, name, email, course_id) VALUES (9, 'Ivy Chen', 'ivy@example.com', 9);
INSERT INTO student (id, name, email, course_id) VALUES (10, 'Jack Wong', 'jack@example.com', 10);

