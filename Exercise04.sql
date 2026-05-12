CREATE DATABASE ss10;
USE ss10;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Patients VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');
INSERT INTO Departments VALUES
(1, 'Noi'),
(2, 'Ngoai');
INSERT INTO Invoices VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory 
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol', 'B001', '2026-01-10', 500),
('Paracetamol', 'B002', '2025-12-01', 300),
('Amoxicillin', 'B003', '2025-11-15', 200),
('Vitamin C', 'B004', '2026-05-20', 1000);

CREATE INDEX idx_drug_name
ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date
ON Pharmacy_Inventory(Expiry_Date);
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';
CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%mol%';
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Par%';

ALTER TABLE Pharmacy_Inventory
ADD FULLTEXT(Drug_Name);

SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name)
AGAINST('Paracetamol');

/*
Composite Index (Drug_Name, Expiry_Date) tối ưu hơn 2 index riêng khi truy vấn đồng thời 2 cột.
LIKE '%keyword%' làm DB phải quét toàn bảng nên index gần như bị vô hiệu hóa.
LIKE 'Par%' vẫn có thể dùng index.
Full-text Search giúp tìm kiếm gần đúng hiệu quả hơn trên dữ liệu lớn.
*/