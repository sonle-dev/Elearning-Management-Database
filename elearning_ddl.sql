CREATE DATABASE ElearningDB;
CREATE SCHEMA elearning;

CREATE TABLE elearning.Students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE elearning.Instructors (
    instructor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE elearning.Courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT NOT NULL,
    CONSTRAINT fk_courses_instructors FOREIGN KEY (instructor_id) references elearning.Instructors(instructor_id)
);

CREATE TABLE elearning.Enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    CONSTRAINT fk_enrollments_students FOREIGN KEY (student_id) references elearning.Students (student_id),
    CONSTRAINT fk_enrollments_courses FOREIGN KEY (course_id) references elearning.Courses (course_id)
);

CREATE TABLE elearning.Assignments (
    assignment_id SERIAL PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL,
    CONSTRAINT fk_assignments_courses FOREIGN KEY ( course_id ) references elearning.Courses (course_id)
);

CREATE TABLE elearning.Submissions (
    submission_id SERIAL PRIMARY KEY,
    assignment_id INT NOT NULL,
    student_id INT NOT NULL,
    submission_date DATE NOT NULL,
    grade FLOAT,
    CONSTRAINT check_submission_grade CHECK (grade >=0 AND grade <= 100 ),
    CONSTRAINT fk_submissions_assignments FOREIGN KEY ( assignment_id ) references elearning.Assignments (assignment_id),
    CONSTRAINT fk_submissions_Students FOREIGN KEY ( student_id ) references elearning.Students (student_id)
);

DROP TABLE elearning.Submissions;
DROP TABLE elearning.Assignments;
DROP TABLE elearning.Enrollments;
DROP TABLE elearning.Courses;
DROP TABLE elearning.Instructors;
DROP TABLE elearning.Students;