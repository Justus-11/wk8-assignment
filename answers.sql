-- Create Database
DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- ==============================
-- TABLES
-- ==============================

-- Table: Departments
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(100) NOT NULL
);

-- Table: Doctors
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: Patients
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    Gender ENUM('Male','Female','Other') NOT NULL,
    Phone VARCHAR(20) UNIQUE,
    Address VARCHAR(200)
);

-- Table: Appointments
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Reason VARCHAR(200),
    Status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: Treatments
CREATE TABLE Treatments (
    TreatmentID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT NOT NULL,
    Diagnosis VARCHAR(200) NOT NULL,
    Prescription VARCHAR(200),
    Notes TEXT,
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: Bills
CREATE TABLE Bills (
    BillID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    AppointmentID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentStatus ENUM('Paid','Unpaid','Pending') DEFAULT 'Pending',
    BillDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Table: Users (for login / staff management)
CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role ENUM('Admin','Doctor','Nurse','Receptionist') NOT NULL,
    DoctorID INT NULL,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ==============================
-- SAMPLE DATA
-- ==============================

-- Departments
INSERT INTO Departments (DeptName, Location) VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Pediatrics', 'Block C'),
('Orthopedics', 'Block D');

-- Doctors
INSERT INTO Doctors (FirstName, LastName, Email, Phone, DepartmentID) VALUES
('John', 'Smith', 'john.smith@hospital.com', '0712345678', 1),
('Emily', 'Clark', 'emily.clark@hospital.com', '0723456789', 2),
('Michael', 'Brown', 'michael.brown@hospital.com', '0734567890', 3),
('Sarah', 'Lee', 'sarah.lee@hospital.com', '0745678901', 4);

-- Patients
INSERT INTO Patients (FirstName, LastName, DOB, Gender, Phone, Address) VALUES
('Alice', 'Johnson', '1990-05-12', 'Female', '0798765432', 'Nairobi'),
('Robert', 'Miller', '1985-11-23', 'Male', '0787654321', 'Mombasa'),
('Sophia', 'Davis', '2000-03-05', 'Female', '0776543210', 'Kisumu');

-- Appointments
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Reason, Status) VALUES
(1, 1, '2025-09-25 10:00:00', 'Chest Pain', 'Scheduled'),
(2, 2, '2025-09-26 14:30:00', 'Headache & Dizziness', 'Scheduled'),
(3, 3, '2025-09-27 09:00:00', 'Child Fever', 'Completed');

-- Treatments
INSERT INTO Treatments (AppointmentID, Diagnosis, Prescription, Notes) VALUES
(1, 'Angina', 'Aspirin, Beta-blocker', 'Monitor blood pressure'),
(2, 'Migraine', 'Paracetamol, Rest', 'Avoid stress'),
(3, 'Viral Infection', 'Antibiotics', 'Rest for 5 days');

-- Bills
INSERT INTO Bills (PatientID, AppointmentID, Amount, PaymentStatus) VALUES
(1, 1, 5000.00, 'Pending'),
(2, 2, 3000.00, 'Unpaid'),
(3, 3, 2000.00, 'Paid');

-- Users
INSERT INTO Users (Username, PasswordHash, Role, DoctorID) VALUES
('admin1', 'hashedpassword123', 'Admin', NULL),
('drsmith', 'hashedpassword456', 'Doctor', 1),
('nursejoy', 'hashedpassword789', 'Nurse', NULL),
('reception1', 'hashedpassword321', 'Receptionist', NULL);
