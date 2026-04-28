CREATE DATABASE gym_manager;
USE gym_manager;

-- 1. Members
CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    membership_type VARCHAR(50),
    join_date DATE,
    CHECK (membership_type IN ('Basic','Premium','Vip','Vip Elite'))
);

-- 2. Trainers
CREATE TABLE Trainers (
    trainer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100),
    experience INT,
    salary DECIMAL(12,2),
    CHECK (specialty IN ('Strength Training','Yoga & Pilates','Functional Fitness'))
);

-- 3. Classes
CREATE TABLE Classes (
    class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(100) UNIQUE,
    trainer_id VARCHAR(5),
    schedule_time DATETIME,
    max_capacity INT,
    fee DECIMAL(10,2),
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
);

-- 4. Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(5),
    member_id VARCHAR(5),
    status VARCHAR(20),
    enroll_date DATE,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    UNIQUE (class_id, member_id),
    CHECK (status IN ('Confirmed','Pending','Canceled'))
);

-- Members
INSERT INTO Members 
VALUES
('M01','Nguyễn Văn An','an.nguyen@gmail.com','0912345678','Premium','2025-01-15'),
('M02','Trần Thị Bình','binh.tran@gmail.com','0987654321','VIP','2025-02-20'),
('M03','Lê Hoàng Cường','cuong.le@gmail.com','0978123456','Basic','2025-03-10'),
('M04','Phạm Minh Dũng','dung.pham@gmail.com','0909876543','Premium','2025-04-05');

-- Trainers
INSERT INTO Trainers 
VALUES
('T01','Coach Alex','Strength Training',8,25000000),
('T02','Huấn luyện viên Lan','Yoga & Pilates',6,18000000),
('T03','Coach Minh','Functional Fitness',10,30000000);

-- Classes
INSERT INTO Classes 
VALUES
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000);

-- Enrollments
INSERT INTO Enrollments (class_id, member_id, status, enroll_date) 
VALUES
('C01','M01','Confirmed','2025-11-01'),
('C02','M02','Confirmed','2025-11-02'),
('C01','M03','Canceled','2025-11-03'),
('C04','M01','Confirmed','2025-11-05'),
('C03','M04','Pending','2025-11-08');

-- 4. Tăng fee lớp C03 thêm 20%
UPDATE Classes
SET fee = fee * 1.2
WHERE class_id = 'C03';

-- 5. Update membership
UPDATE Members
SET membership_type = 'VIP Elite'
WHERE member_id = 'M02';

-- 6. Xóa trạng thái Cancelled
DELETE FROM Enrollments
WHERE status = 'Canceled';

-- 7. Thêm CHECK fee >= 0
ALTER TABLE Classes
ADD CONSTRAINT chk_fee CHECK (fee >= 0);

-- 8. Default status
ALTER TABLE Enrollments
MODIFY status VARCHAR(20) DEFAULT 'Pending';

-- 9. Thêm cột gender
ALTER TABLE Members
ADD gender VARCHAR(10);

-- 10
SELECT c.*
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
WHERE t.specialty LIKE '%Strength%' OR t.specialty LIKE '%Fitness%';

-- 11
SELECT full_name, email
FROM Members
WHERE full_name LIKE '%n%';

-- 12
SELECT class_id, class_name, schedule_time
FROM Classes
ORDER BY schedule_time ASC;

-- 13
SELECT *
FROM Classes
ORDER BY fee ASC
LIMIT 3 OFFSET 0;

-- 14
SELECT c.class_name, t.specialty
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
LIMIT 2 OFFSET 1;

-- 15
UPDATE Classes
SET fee = fee * 0.85
WHERE TIME(schedule_time) < '12:00:00';

-- 16
UPDATE Members
SET full_name = UPPER(full_name);

-- 17
DELETE FROM Classes
WHERE fee = 0;

-- 18
SELECT e.enrollment_id, m.full_name, c.class_name, t.full_name AS trainer_name
FROM Enrollments e
JOIN Members m ON e.member_id = m.member_id
JOIN Classes c ON e.class_id = c.class_id
JOIN Trainers t ON c.trainer_id = t.trainer_id
WHERE e.status = 'Confirmed';

-- 19
SELECT c.class_name, c.schedule_time
FROM Classes c
LEFT JOIN Enrollments e ON c.class_id = e.class_id
WHERE e.class_id IS NULL;

-- 20
SELECT status, COUNT(*) AS total
FROM Enrollments
GROUP BY status;

-- 21
SELECT m.full_name, COUNT(e.class_id) AS total_classes
FROM Members m
JOIN Enrollments e ON m.member_id = e.member_id
GROUP BY m.member_id
HAVING COUNT(e.class_id) >= 2;

-- 22
SELECT *
FROM Classes
WHERE fee < (SELECT AVG(fee) FROM Classes);

