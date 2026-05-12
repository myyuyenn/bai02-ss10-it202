
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

-- Procedure nạp 500.000 dòng  
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

-- Gọi lệnh nạp dữ liệu 
CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '090123456'; 
-- Ghi lại thời gian (Query Took: ~3s)

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';
-- Kết quả sẽ hiện "type: ALL" (Quét toàn bộ bảng - Rất chậm)

CREATE INDEX idx_Phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090123456';
-- Ghi lại thời gian (Query Took: ~0.001s - Nhanh như chớp!)

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';
-- Kết quả hiện "type: ref" và dùng "key: idx_Phone" (Thành công!)