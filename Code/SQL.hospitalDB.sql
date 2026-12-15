
CREATE DATABASE HospitalDB;

USE HospitalDB;

CREATE TABLE Patients
(
    PatientId INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Fees INT,
    Balance INT
);

INSERT INTO Patients
VALUES
(101, 'Arun', 25, 'Male', 'Cardiology', 5000, 2000),
(102, 'Bala', 30, 'Male', 'Neurology', 6000, 3000),
(103, 'Priya', 22, 'Female', 'Cardiology', 4000, 1500),
(104, 'Divya', 28, 'Female', 'Orthopedic', 7000, 4000),
(105, 'Kumar', 35, 'Male', 'Neurology', 8000, 5000);

SELECT * FROM Patients;

CREATE PROCEDURE GetAllPatients
AS
BEGIN
    SELECT * FROM Patients;
END;

EXEC GetAllPatients;

CREATE PROCEDURE GetPatientById
    @PatientId INT
AS
BEGIN
    SELECT * FROM Patients
    WHERE PatientId = @PatientId;
END;

EXEC GetPatientById 101;

CREATE PROCEDURE GetPatientDept
    @Department VARCHAR(50)
AS
BEGIN
    SELECT * FROM Patients
    WHERE Department = @Department;
END;

EXEC GetPatientDept 'Cardiology';

CREATE PROCEDURE UpdatePatientFees
    @PatientId INT,
    @NewFees INT
AS
BEGIN
    IF EXISTS
    (
        SELECT 1 FROM Patients
        WHERE PatientId = @PatientId
    )
    BEGIN
        UPDATE Patients
        SET Fees = @NewFees
        WHERE PatientId = @PatientId;

        PRINT 'Fees Updated Successfully';
    END
    ELSE
    BEGIN
        PRINT 'Patient Not Found';
    END
END;

EXEC UpdatePatientFees 101, 9000;

SELECT * FROM Patients;

CREATE PROCEDURE InsertPatient
    @PatientId INT,
    @PatientName VARCHAR(50),
    @Age INT,
    @Gender VARCHAR(10),
    @Department VARCHAR(50),
    @Fees INT,
    @Balance INT
AS
BEGIN
    INSERT INTO Patients
    VALUES
    (
        @PatientId,
        @PatientName,
        @Age,
        @Gender,
        @Department,
        @Fees,
        @Balance
    );

    PRINT 'Patient Inserted Successfully';
END;

EXEC InsertPatient 106, 'Mani', 40, 'Male', 'ENT', 3000, 1000;

SELECT * FROM Patients;

CREATE PROCEDURE DeletePatient
    @PatientId INT
AS
BEGIN
    DELETE FROM Patients
    WHERE PatientId = @PatientId;

    PRINT 'Patient Deleted Successfully';
END;

EXEC DeletePatient 106;

CREATE PROCEDURE GetDepartmentCount
AS
BEGIN
    SELECT Department, COUNT(*) AS TotalPatients
    FROM Patients
    GROUP BY Department;
END;

EXEC GetDepartmentCount;

CREATE PROCEDURE SetBalance
    @PatientId INT,
    @Amount INT
AS
BEGIN
    UPDATE Patients
    SET Balance = Balance + @Amount
    WHERE PatientId = @PatientId;

    PRINT 'Balance Updated Successfully';
END;

EXEC SetBalance 102, 1000;

SELECT * FROM Patients;

BEGIN TRANSACTION;

UPDATE Patients
SET Balance = Balance + 1000
WHERE PatientId = 102;

SELECT * FROM Patients;

ROLLBACK TRANSACTION;

SELECT * FROM Patients;

BEGIN TRANSACTION;

UPDATE Patients
SET Balance = Balance + 1000
WHERE PatientId = 102;

COMMIT TRANSACTION;

SELECT * FROM Patients;

SELECT * FROM Patients
WHERE Age > 25;

SELECT * FROM Patients
WHERE Fees > 5000;

SELECT Department, COUNT(*) AS TotalPatients
FROM Patients
GROUP BY Department;

SELECT * FROM Patients;
