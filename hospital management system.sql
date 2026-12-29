CREATE DATABASE Hospital_Management;

USE Hospital_Management;
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    registration_date DATE,
    admission_date DATE,
    discharge_date DATE
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    experience_years INT
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    treatment_date DATE,
    FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id)
        REFERENCES Appointments(appointment_id)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

INSERT INTO Patients VALUES
(1,'Rahul Patel','2002-05-10','Male','9876543210','rahul@gmail.com','Ahmedabad','2026-01-01','2026-01-05','2026-01-08'),
(2,'Priya Shah','2001-08-15','Female','9876543211','priya@gmail.com','Surat','2026-01-02','2026-02-01','2026-02-04'),
(3,'Amit Mehta','2000-03-20','Male','9876543212','amit@gmail.com','Vadodara','2026-01-03','2026-03-05','2026-03-10'),
(4,'Neha Joshi','2003-11-25','Female','9876543213','neha@gmail.com','Rajkot','2026-01-04','2026-04-01','2026-04-03'),
(5,'Karan Desai','2002-07-12','Male','9876543214','karan@gmail.com','Ahmedabad','2026-01-05','2026-05-01','2026-05-06');

INSERT INTO Doctors VALUES
(1,'Dr. Rajesh Patel','Cardiology','9876500001','rajesh@gmail.com','Monday-Friday',1500,18),
(2,'Dr. Meera Shah','Neurology','9876500002','meera@gmail.com','Monday-Saturday',1200,10),
(3,'Dr. Amit Desai','Dermatology','9876500003','amitd@gmail.com','Tuesday-Saturday',1000,4),
(4,'Dr. Neha Joshi','Orthopedics','9876500004','neha@gmail.com','Monday-Friday',1800,16),
(5,'Dr. Karan Mehta','Cardiology','9876500005','karan@gmail.com','Monday-Saturday',2000,8);

INSERT INTO Appointments VALUES
(1,1,1,'2026-01-10','Completed'),
(2,2,2,'2026-02-10','Completed'),
(3,3,3,'2026-03-10','Scheduled'),
(4,4,4,'2026-04-10','Cancelled'),
(5,5,5,'2026-05-10','Completed');

INSERT INTO Medical_Records VALUES
(1,1,1,'Heart Problem','Medicine A','2026-01-10'),
(2,2,2,'Headache','Medicine B','2026-02-10'),
(3,3,3,'Skin Allergy','Medicine C','2026-03-10'),
(4,4,4,'Bone Pain','Medicine D','2026-04-10'),
(5,5,5,'Heart Checkup','Medicine E','2026-05-10');

INSERT INTO Billing VALUES
(1,1,1,5000,'Paid','2026-01-10'),
(2,2,2,7000,'Paid','2026-02-10'),
(3,3,3,3000,'Pending','2026-03-10'),
(4,4,4,8000,'Cancelled','2026-04-10'),
(5,5,5,9000,'Paid','2026-05-10');

INSERT INTO Departments VALUES
(1,'Cardiology'),
(2,'Neurology'),
(3,'Dermatology'),
(4,'Orthopedics'),
(5,'General Medicine');

INSERT INTO Doctor_Department VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,1);

SHOW TABLES;

SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Appointments;
SELECT * FROM Medical_Records;
SELECT * FROM Billing;
SELECT * FROM Departments;
SELECT * FROM Doctor_Department;

INSERT INTO Patients
VALUES (6,'Riya Patel','2004-06-10','Female',
'9876543215','riya@gmail.com','Surat',
'2026-06-01',NULL,NULL);

UPDATE Patients
SET address = 'Ahmedabad'
WHERE patient_id = 6;

DELETE FROM Patients
WHERE patient_id = 6;

SELECT * FROM Patients
WHERE patient_id = 1;

SELECT * FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT p.name, SUM(b.amount) AS total_payment
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_payment DESC
LIMIT 5;

SELECT * FROM Doctors
WHERE consultation_fee > 1000;

SELECT * FROM Appointments
WHERE status = 'Scheduled'
AND doctor_id = 3;

SELECT * FROM Doctors
WHERE specialization = 'Cardiology'
OR specialization = 'Neurology';

SELECT * FROM Patients p
WHERE NOT EXISTS (
    SELECT 1
    FROM Appointments a
    WHERE a.patient_id = p.patient_id
    AND a.appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

SELECT * FROM Doctors
ORDER BY specialization ASC;

SELECT d.name, COUNT(a.patient_id) AS total_patients
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

SELECT dep.department_name,
SUM(b.amount) AS total_revenue
FROM Departments dep
JOIN Doctor_Department dd
ON dep.department_id = dd.department_id
JOIN Appointments a
ON dd.doctor_id = a.doctor_id
JOIN Billing b
ON a.appointment_id = b.appointment_id
GROUP BY dep.department_id, dep.department_name;

SELECT SUM(amount) AS total_revenue
FROM Billing;

SELECT d.name, COUNT(a.appointment_id) AS visits
FROM Doctors d
JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
ORDER BY visits DESC
LIMIT 1;

SELECT AVG(consultation_fee) AS average_fee
FROM Doctors;

SELECT MAX(consultation_fee) FROM Doctors;

SELECT MIN(consultation_fee) FROM Doctors;

SELECT COUNT(*) FROM Doctors;

SELECT d.name, dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd
ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dep
ON dd.department_id = dep.department_id;

SELECT p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id;

SELECT p.name, a.appointment_id
FROM Patients p
RIGHT JOIN Appointments a
ON p.patient_id = a.patient_id;

SELECT p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id

UNION

SELECT p.name, a.appointment_id
FROM Patients p
RIGHT JOIN Appointments a
ON p.patient_id = a.patient_id;

SELECT a.*
FROM Appointments a
LEFT JOIN Billing b
ON a.appointment_id = b.appointment_id
WHERE b.invoice_id IS NULL;

SELECT p.*
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

SELECT d.name
FROM Doctors d
WHERE (
    SELECT COUNT(*)
    FROM Appointments a
    WHERE a.doctor_id = d.doctor_id
) > 50;

SELECT p.name
FROM Patients p
WHERE p.patient_id = (
    SELECT patient_id
    FROM Billing
    GROUP BY patient_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
);

SELECT *
FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

SELECT MONTH(appointment_date) AS visit_month,
COUNT(*) AS total_visits
FROM Appointments
GROUP BY MONTH(appointment_date);

SELECT patient_id,
DATEDIFF(discharge_date, admission_date) AS stay_days
FROM Patients
WHERE admission_date IS NOT NULL
AND discharge_date IS NOT NULL;

SELECT record_id,
DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_date
FROM Medical_Records;

SELECT UPPER(name) FROM Patients;

SELECT TRIM(name) FROM Doctors;

UPDATE Patients
SET phone_number = 'Not Available'
WHERE phone_number IS NULL OR phone_number = '';

SELECT * FROM Patients;

SELECT d.name,
COUNT(a.appointment_id) AS total_patients,
RANK() OVER (
    ORDER BY COUNT(a.appointment_id) DESC
) AS doctor_rank
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

SELECT payment_month, monthly_revenue,
SUM(monthly_revenue) OVER (
    ORDER BY payment_month
) AS cumulative_revenue
FROM (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
    SUM(amount) AS monthly_revenue
    FROM Billing
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
) AS monthly_data;

SELECT appointment_id, appointment_date,
COUNT(*) OVER (
    ORDER BY appointment_date, appointment_id
) AS running_total
FROM Appointments;

SELECT p.name,
CASE
    WHEN COUNT(m.record_id) > 5 THEN 'High'
    WHEN COUNT(m.record_id) BETWEEN 3 AND 5 THEN 'Medium'
    ELSE 'Low'
END AS Patient_Risk_Level
FROM Patients p
LEFT JOIN Medical_Records m
ON p.patient_id = m.patient_id
GROUP BY p.patient_id, p.name;

SELECT name, experience_years,
CASE
    WHEN experience_years > 15 THEN 'Senior'
    WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
    ELSE 'Junior'
END AS experience_category
FROM Doctors;



