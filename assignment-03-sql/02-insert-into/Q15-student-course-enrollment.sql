-- Q15: Student Course Enrollment
INSERT INTO students (student_id, student_name, email, age)
VALUES
    (501, 'Arun Prakash', 'arun@example.com', 20),
    (502, 'Kavya Devi', 'kavya@example.com', 19),
    (503, 'Rohit Kumar', 'rohit@example.com', 21);

INSERT INTO courses (course_id, course_name, duration_months)
VALUES
    (601, 'Python Programming', 6),
    (602, 'Data Science', 8);

-- enrollment_status is omitted so DEFAULT 'Active' is applied.
INSERT INTO enrollments (enrollment_id, student_id, course_id)
VALUES
    (701, 501, 601),
    (702, 502, 601),
    (703, 503, 602);
