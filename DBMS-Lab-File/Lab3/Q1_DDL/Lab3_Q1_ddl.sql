CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50)
);

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Age INT,
    Contact VARCHAR(15)
);

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    AppointmentTime TIME,
    Status VARCHAR(20) CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Treatment (
    TreatmentID INT PRIMARY KEY,
    AppointmentID INT,
    Diagnosis VARCHAR(200),
    TreatmentDate DATE,
    FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID)
);

CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    TreatmentID INT,
    Medicine VARCHAR(100),
    Dosage VARCHAR(50),
    FOREIGN KEY (TreatmentID) REFERENCES Treatment(TreatmentID)
);

DESCRIBE Doctor;
DESCRIBE Patient;
DESCRIBE Appointment;
DESCRIBE Treatment;
DESCRIBE Prescription;
