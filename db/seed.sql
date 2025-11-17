-- USERS
INSERT INTO public.users (full_name, email, password_hash, role, metadata)
VALUES
('Alice Teacher', 'alice@example.com', 'hash1', 'teacher', '{}'),
('Bob Student', 'bob@example.com', 'hash2', 'student', '{}'),
('Charlie Student', 'charlie@example.com', 'hash3', 'student', '{}'),
('Admin User', 'admin@example.com', 'hash4', 'admin', '{}');

-- COURSES
INSERT INTO public.courses (teacher_id, title, description, level)
VALUES
((SELECT id FROM public.users WHERE email='alice@example.com'),
 'Math Basics', 'Intro to Mathematics', 'beginner'),
((SELECT id FROM public.users WHERE email='alice@example.com'),
 'Physics 101', 'Basic Physics Concepts', 'intermediate');

-- ENROLLMENTS
INSERT INTO public.enrollments (user_id, course_id)
VALUES
((SELECT id FROM public.users WHERE email='bob@example.com'),
 (SELECT id FROM public.courses WHERE title='Math Basics')),
((SELECT id FROM public.users WHERE email='charlie@example.com'),
 (SELECT id FROM public.courses WHERE title='Math Basics')),
((SELECT id FROM public.users WHERE email='bob@example.com'),
 (SELECT id FROM public.courses WHERE title='Physics 101'));

-- ASSIGNMENTS
INSERT INTO public.assignments (course_id, title, instructions, due_date)
VALUES
((SELECT id FROM public.courses WHERE title='Math Basics'),
 'Algebra Exercise', 'Solve the following algebra problems', NOW() + interval '7 days'),
((SELECT id FROM public.courses WHERE title='Physics 101'),
 'Newton Laws Homework', 'Explain Newton’s three laws with examples', NOW() + interval '5 days'),
((SELECT id FROM public.courses WHERE title='Math Basics'),
 'Geometry Worksheet', 'Answer the geometry questions attached', NOW() + interval '10 days');

-- SUBMISSIONS
INSERT INTO public.submissions (assignment_id, student_id, content, status, grade)
VALUES
((SELECT id FROM public.assignments WHERE title='Algebra Exercise'),
 (SELECT id FROM public.users WHERE email='bob@example.com'),
 'My Algebra answers...', 'submitted', 85),
((SELECT id FROM public.assignments WHERE title='Newton Laws Homework'),
 (SELECT id FROM public.users WHERE email='bob@example.com'),
 'My physics assignment...', 'graded', 90),
((SELECT id FROM public.assignments WHERE title='Geometry Worksheet'),
 (SELECT id FROM public.users WHERE email='charlie@example.com'),
 'Geometry answers...', 'submitted', NULL);
