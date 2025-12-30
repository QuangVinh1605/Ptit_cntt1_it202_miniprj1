CREATE DATABASE IF NOT EXISTS BaiTapThucHanh;
USE BaiTapThucHanh;

DROP TABLE IF EXISTS score;
DROP TABLE IF EXISTS enrollment;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS teacher;
DROP TABLE IF EXISTS student;
CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);


CREATE TABLE course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    num_sessions INT CHECK (num_sessions > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);

-- 4. Tạo bảng Đăng ký học (Enrollment)
CREATE TABLE enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_id, course_id), -- Không cho phép SV đăng ký trùng 1 khóa
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE score (
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);
-- Phần II: Nhập dữ liệu ban đầu
INSERT INTO student (full_name, dob, email) VALUES 
('Nguyen Van A', '2003-01-01', 'ana@gmail.com'),
('Tran Thi B', '2003-05-12', 'binht@gmail.com'),
('Le Minh C', '2004-10-20', 'chaulm@gmail.com'),
('Pham Van D', '2002-12-30', 'dungpv@gmail.com'),
('Hoang Thi E', '2003-08-15', 'emht@gmail.com');

INSERT INTO teacher (full_name, email) VALUES 
('Thay Son', 'son.gv@school.edu.vn'),
('Co Lien', 'lien.gv@school.edu.vn'),
('Thay Hung', 'hung.gv@school.edu.vn'),
('Co Ha', 'ha.gv@school.edu.vn'),
('Thay Nam', 'nam.gv@school.edu.vn');

INSERT INTO course (course_name, description, num_sessions, teacher_id) VALUES 
('SQL Basic', 'Hoc ve CSDL co ban', 12, 1),
('Java Core', 'Lap trinh Java nang cao', 20, 2),
('Python for AI', 'Python cho tri tue nhan tao', 15, 3),
('Web Design', 'Thiet ke giao dien Web', 10, 4),
('Data Science', 'Khoa hoc du lieu', 18, 5);

INSERT INTO enrollment (student_id, course_id, enroll_date) VALUES 
(1, 1, '2025-12-20'), (1, 2, '2025-12-21'),
(2, 1, '2025-12-20'), (3, 3, '2025-12-22'),
(4, 4, '2025-12-25');

INSERT INTO score (student_id, course_id, midterm_score, final_score) VALUES 
(1, 1, 8.5, 9.0), (1, 2, 7.0, 8.0),
(2, 1, 6.5, 7.5), (3, 3, 9.0, 9.5);

-- Phần III: Cập nhật dữ liệu
UPDATE student SET email = 'nguyenvana_updated@gmail.com' WHERE student_id = 1;
UPDATE course SET description = 'SQL nang cao va toi uu' WHERE course_id = 1;
UPDATE score SET final_score = 10.0 WHERE student_id = 1 AND course_id = 1;
-- Phần IV: Xóa dữ liệu
DELETE FROM score WHERE student_id = 4 AND course_id = 4;
DELETE FROM enrollment WHERE student_id = 4 AND course_id = 4;

-- Phần V: Truy vấn dữ liệu
SELECT * FROM student;
SELECT * FROM teacher;
SELECT * FROM course;
SELECT * FROM enrollment;
SELECT * FROM score;