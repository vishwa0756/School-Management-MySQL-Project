🏫 School Management System (MySQL Project)
Project Overview

This is a simple School Management System built entirely using MySQL commands.
It helps manage:

Students

Teachers

Courses

Enrollments

Attendance

Marks



Database Structure
Tables

students

student_id (PK)

name

age

class

teachers

teacher_id (PK)

name

subject

courses

course_id (PK)

course_name

teacher_id (FK → teachers)

enrollments

enrollment_id (PK)

student_id (FK → students)

course_id (FK → courses)

attendance

attendance_id (PK)

student_id (FK → students)

course_id (FK → courses)

date

status (Present / Absent)

marks

marks_id (PK)

student_id (FK → students)

course_id (FK → courses)

marks_obtained

total_marks

