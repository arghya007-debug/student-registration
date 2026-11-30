-- (a) Insert a confirmed student registration
INSERT INTO students
    (registration_id, full_name, gender, dob, email, phone, address,
     prev_percentage, semester, department_id, total_fee, reg_status)
VALUES
    ('REG-IT-2026-4821', 'Arghya Mondal', 'Male', '2006-06-22',
     'arghyamondal2006@gmail.com', '9876543210', 'Haldia, Purba Medinipur, WB',
     88.50, 5, 1, 75000.00, 'REGISTERED');

-- (b) Count currently registered students in a department
SELECT COUNT(*) AS enrolled_students
FROM   students
WHERE  department_id = 1
  AND  reg_status = 'REGISTERED';

-- (c) Retrieve a student registration using registration ID
SELECT s.registration_id, s.full_name, d.dept_name, s.semester,
       s.email, s.phone, s.total_fee, s.reg_status
FROM   students s
JOIN   departments d ON d.id = s.department_id
WHERE  s.registration_id = 'REG-IT-2026-4821;
