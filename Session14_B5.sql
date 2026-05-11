CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa


-- Phần B: Triển khai Code & Kiểm thử

-- 1. SUB-PROCEDURE: Tìm giường trống theo khoa
DROP PROCEDURE IF EXISTS FindAvailableBed;
DELIMITER //
CREATE PROCEDURE FindAvailableBed(
    IN p_dept_id INT,
    OUT p_bed_id INT
)
BEGIN
    -- Tìm giường đầu tiên có patient_id là NULL trong khoa chỉ định
    SELECT bed_id INTO p_bed_id
    FROM Beds
    WHERE dept_id = p_dept_id AND patient_id IS NULL
    LIMIT 1;
END //
DELIMITER ;

-- 2. MASTER PROCEDURE: Điều phối nhập viện
DROP PROCEDURE IF EXISTS AdmitPatient;
DELIMITER //
CREATE PROCEDURE AdmitPatient(
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_appointment_date DATETIME,
    IN p_dept_id INT,
    OUT p_status_message VARCHAR(255)
)
BEGIN
    DECLARE v_bed_id INT DEFAULT NULL;
    DECLARE v_is_inpatient INT DEFAULT 0;
    DECLARE v_next_id INT;

    -- Bộ phanh khẩn cấp Rollback khi có lỗi hệ thống
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SET p_status_message = 'Error: System failure during admission process.';
    END;

    -- CHỐT KIỂM TRA 1: Bệnh nhân đã có giường chưa?
    SELECT COUNT(*) INTO v_is_inpatient FROM Beds WHERE patient_id = p_patient_id;
    
    IF v_is_inpatient > 0 THEN
        SET p_status_message = 'Từ chối: Bệnh nhân đang lưu trú';
    ELSE
        -- KHỞI TẠO GIAO DỊCH
        START TRANSACTION;

        -- GỌI PROCEDURE PHỤ: Dò tìm giường
        CALL FindAvailableBed(p_dept_id, v_bed_id);

        -- CHỐT KIỂM TRA 2: Kiểm tra kết quả trả về
        IF v_bed_id IS NULL THEN
            ROLLBACK;
            SET p_status_message = 'Từ chối: Khoa hiện đã hết giường';
        ELSE
            -- Tự động tính ID lịch khám tiếp theo (Không dùng RAND)
            SELECT IFNULL(MAX(appointment_id), 0) + 1 INTO v_next_id FROM Appointments;

            -- THAO TÁC 1: Tạo lịch khám mới
            INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status)
            VALUES (v_next_id, p_patient_id, p_doctor_id, p_appointment_date, 'Pending');

            -- THAO TÁC 2: Cập nhật gán giường bệnh
            UPDATE Beds 
            SET patient_id = p_patient_id 
            WHERE bed_id = v_bed_id;

            -- XÁC NHẬN GIAO DỊCH
            COMMIT;
            SET p_status_message = CONCAT('Thành công: Nhập viện tại giường số ', v_bed_id);
        END IF;
    END IF;
END //
DELIMITER ;


SET @msg = '';

-- Kịch bản 1: Nhập viện thành công
-- BN 3 (Le Hoang Cuong) chưa có giường. Khoa 2 (Khoa Noi) có giường 201 đang trống (NULL).
CALL AdmitPatient(3, 101, '2026-05-20 08:00:00', 2, @msg);
SELECT @msg AS 'Scenario_1_Success'; 
-- Kết quả kỳ vọng: "Thành công: Nhập viện tại giường số 201"

-- Kịch bản 2: Bẫy hết giường trống
-- BN 3 sau khi đã có giường 201, ta thử cho một BN khác nhập viện vào Khoa 2. 
-- Vì khoa 2 chỉ có 1 giường và đã bị BN 3 chiếm, hệ thống sẽ báo hết giường.
CALL AdmitPatient(100, 101, '2026-05-20 09:00:00', 2, @msg);
SELECT @msg AS 'Scenario_2_Full'; 
-- Kết quả kỳ vọng: "Từ chối: Khoa hiện đã hết giường"

-- Kịch bản 3: Bẫy bệnh nhân đang nội trú
-- BN 1 (Nguyen Van An) đã nằm giường 101 theo dữ liệu mẫu. Thử cho BN 1 nhập viện lần nữa.
CALL AdmitPatient(1, 101, '2026-05-20 10:00:00', 2, @msg);
SELECT @msg AS 'Scenario_3_Already_In'; 
-- Kết quả kỳ vọng: "Từ chối: Bệnh nhân đang lưu trú"

-- Kịch bản 4: Chuyển vào Khoa không tồn tại (Dùng ID bệnh nhân mới hoàn toàn)
-- Sử dụng p_patient_id = 999 (Giả định BN này chưa nhập viện)
CALL AdmitPatient(999, 101, '2026-05-20 11:00:00', 999, @msg);
SELECT @msg AS 'Scenario_4_Invalid_Dept'; 
-- KẾT QUẢ KỲ VỌNG: "Từ chối: Khoa hiện đã hết giường"