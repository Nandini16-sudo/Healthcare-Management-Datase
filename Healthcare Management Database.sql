CREATE DATABASE healthcare_management_db;

USE healthcare_management_db;
-- TABLE CREATION
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    medication_name VARCHAR(100) NOT NULL,
    strength VARCHAR(50),
    form VARCHAR(50)
);

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_start DATETIME NOT NULL,
    appointment_end DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    reason VARCHAR(255),

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id),

    CHECK (appointment_end > appointment_start),

    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled', 'No-show'))
);

CREATE TABLE medical_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE,
    diagnosis VARCHAR(255) NOT NULL,
    treatment TEXT,
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id)
);

CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    record_id INT NOT NULL,
    medication_id INT NOT NULL,
    prescription_date DATE NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    frequency VARCHAR(100) NOT NULL,
    duration_days INT NOT NULL,
    quantity INT NOT NULL,
    instructions TEXT,

    FOREIGN KEY (record_id)
        REFERENCES medical_records(record_id),

    FOREIGN KEY (medication_id)
        REFERENCES medications(medication_id),

    CHECK (duration_days > 0),
    CHECK (quantity > 0)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Pending',

    FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id),

    CHECK (amount >= 0),

    CHECK (payment_status IN ('Pending', 'Paid', 'Failed', 'Refunded'))
);

SHOW TABLES;

DESCRIBE patients;
DESCRIBE doctors;
DESCRIBE medications;
DESCRIBE appointments;
DESCRIBE medical_records;
DESCRIBE prescriptions;
DESCRIBE payments;

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'healthcare_management_db'AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;

-- INSERT SAMPLE DATA
INSERT INTO patients
(first_name, last_name, date_of_birth, gender, email, phone, address)
VALUES
('Naveen', 'Rao', '1996-03-14', 'Male','naveen.rao@example.com', '4915222000001', 'Munich, Germany'),

('Sneha', 'Nair', '1999-07-21', 'Female', 'sneha.nair@example.com', '4915222000002', 'Deggendorf, Germany'),

('Aditya', 'Mehta', '1994-11-09', 'Male','aditya.mehta@example.com', '4915222000003', 'Regensburg, Germany'),

('Divya', 'Iyer', '1998-01-26', 'Female', 'divya.iyer@example.com', '4915222000004', 'Passau, Germany'),

('Rohan', 'Desai', '2001-05-17', 'Male', 'rohan.desai@example.com', '4915222000005', 'Cham, Germany');

SELECT * FROM patients;

INSERT INTO doctors
(first_name, last_name, specialization, department, email, phone)
VALUES
('William', 'Anderson', 'Cardiologist', 'Cardiology', 'william.anderson@clinic.com', '4915225000001'),

('Emily', 'Roberts', 'Dermatologist', 'Dermatology', 'emily.roberts@clinic.com', '4915225000002'),

('James', 'Walker', 'Neurologist', 'Neurology', 'james.walker@clinic.com', '4915225000003'),

('Anna', 'Weber', 'Pediatrician', 'Pediatrics', 'anna.weber@clinic.com', '4915225000004'),

('Thomas', 'Fischer', 'Orthopedic Surgeon', 'Orthopedics', 'thomas.fischer@clinic.com', '4915225000005');

SELECT * FROM doctors;

INSERT INTO medications
(medication_name, strength, form)
VALUES
('Paracetamol', '500 mg', 'Tablet'),
('Amoxicillin', '250 mg', 'Capsule'),
('Ibuprofen', '400 mg', 'Tablet'),
('Cetirizine', '10 mg', 'Tablet'),
('Omeprazole', '20 mg', 'Capsule');

SELECT * FROM medications;

SELECT patient_id, first_name, last_name FROM patients;

SELECT doctor_id, first_name, last_name FROM doctors;

INSERT INTO appointments
(patient_id, doctor_id, appointment_start, appointment_end, status, reason)
VALUES
(1, 1, '2026-11-26 09:00:00', '2026-11-26 09:30:00', 'Scheduled', 'Regular heart checkup'),

(2, 2, '2026-11-26 10:00:00', '2026-11-26 10:30:00', 'Scheduled', 'Skin consultation'),

(3, 3, '2026-11-26 11:00:00', '2026-11-26 11:30:00', 'Scheduled', 'Headache consultation'),

(4, 4, '2026-11-27 09:00:00', '2026-11-27 09:30:00', 'Scheduled', 'General child health checkup'),

(5, 5, '2026-11-27 10:00:00', '2026-11-27 10:30:00', 'Scheduled', 'Knee pain consultation');

SELECT * FROM appointments;

INSERT INTO medical_records
(appointment_id, diagnosis, treatment, notes)
VALUES
(1, 'Mild hypertension', 'Lifestyle changes and blood pressure monitoring', 'Follow-up recommended'),

(2, 'Skin allergy', 'Antihistamine treatment', 'Avoid suspected allergens'),

(3, 'Migraine', 'Prescribed pain management treatment', 'Monitor headache frequency'),

(4, 'Common cold', 'Rest and supportive care', 'Drink sufficient fluids'),

(5, 'Knee inflammation', 'Rest and physiotherapy recommendation', 'Review after two weeks');

SELECT * FROM medical_records;

INSERT INTO prescriptions
(record_id, medication_id, prescription_date,
 dosage, frequency, duration_days, quantity, instructions)
VALUES
(1, 1, '2026-11-26', '500 mg', 'Twice daily', 5, 10, 'Take after meals'),

(2, 4, '2026-11-26', '10 mg', 'Once daily', 5, 5, 'Take in the evening'),

(3, 3, '2026-11-26', '400 mg', 'Twice daily', 3, 6, 'Take after meals'),

(4, 2, '2026-11-27', '250 mg', 'Three times daily', 5, 15, 'Follow the fictional prescription schedule'),

(5, 3, '2026-11-27', '400 mg', 'Once daily', 3, 3, 'Take after meals');

SELECT * FROM prescriptions;

INSERT INTO payments
(appointment_id, amount, payment_date, payment_method, payment_status)
VALUES
(1, 80.00, '2026-11-26', 'Card', 'Paid'),
(2, 60.00, '2026-11-26', 'Cash', 'Paid'),
(3, 100.00, '2026-11-26', 'Card', 'Pending'),
(4, 50.00, '2026-11-27', 'Cash', 'Paid'),
(5, 90.00, '2026-11-27', 'Bank Transfer', 'Pending');

SELECT * FROM payments;

SELECT 'patients' AS table_name, COUNT(*) AS total_records
FROM patients

UNION ALL

SELECT 'doctors', COUNT(*) FROM doctors

UNION ALL

SELECT 'medications', COUNT(*) FROM medications

UNION ALL

SELECT 'appointments', COUNT(*) FROM appointments

UNION ALL

SELECT 'medical_records', COUNT(*) FROM medical_records

UNION ALL

SELECT 'prescriptions', COUNT(*) FROM prescriptions

UNION ALL

SELECT 'payments', COUNT(*) FROM payments;

SELECT * FROM patients;

-- BASIC QUERIES
SELECT *
FROM patients
WHERE gender = 'Female';

SELECT *
FROM patients
WHERE address LIKE '%Deggendorf%';

SELECT *
FROM patients
ORDER BY first_name ASC;

 -- INNER JOIN
SELECT a.appointment_id, p.first_name, p.last_name, a.appointment_start
FROM appointments a
INNER JOIN patients p
ON a.patient_id = p.patient_id;

SELECT a.appointment_id, p.first_name, p.last_name, a.appointment_start
FROM healthcare_management_db.appointments AS a
INNER JOIN healthcare_management_db.patients AS p
ON a.patient_id = p.patient_id;

-- LEFT JOIN
SELECT d.doctor_id, d.first_name, d.last_name, COUNT(a.appointment_id) AS total_appointments
FROM doctors d 
LEFT JOIN appointments a ON d. doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name;

-- SAMPLE QUERY doctos who have no appoinments

SELECT d.doctor_id, d.first_name, d.last_name, d.specialization
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;

SELECT DISTINCT d.doctor_id, d.first_name, d.last_name, d.specialization
FROM doctors d
INNER JOIN appointments a ON d.doctor_id = a.doctor_id;

SELECT
a.appointment_id,p.first_name AS patient_first_name, p.last_name AS patient_last_name, 
d.first_name AS doctor_first_name, d.last_name AS doctor_last_name, d.specialization, a.appointment_start, a.status
FROM appointments a
INNER JOIN patients p ON a.patient_id = p.patient_id
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;

SELECT mr.record_id,p.first_name AS patient_first_name,p.last_name AS patient_last_name,
d.first_name AS doctor_first_name, d.last_name AS doctor_last_name, mr.diagnosis, mr.treatment, mr.notes
FROM medical_records mr
INNER JOIN appointments a ON mr.appointment_id = a.appointment_id
INNER JOIN patients p ON a.patient_id = p.patient_id
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;

-- RIGHT JOIN
SELECT a.appointment_id,a.appointment_start,a.status,p.payment_id,p.amount,p.payment_status
FROM payments p
RIGHT JOIN appointments a ON p.appointment_id = a.appointment_id;

-- AGGREGATIVE QUERY TOTAL NO OF APPOINMENTS
SELECT COUNT(*) AS total_appointments
FROM appointments;
-- SUM CALCULATE TOTAL PAYMENT AMOUNT
SELECT SUM(amount) AS total_payment_amount
FROM payments;

-- AVG()
SELECT AVG(amount) AS average_payment
FROM payments;

-- MIN()
SELECT MIN(amount) AS lowest_payment
FROM payments;

-- MAX()
SELECT MAX(amount) AS highest_payment
FROM payments;

-- GROUP BY
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id;

-- HAVING
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id
HAVING COUNT(*) > 0;

-- LIKE
SELECT *
FROM patients
WHERE first_name LIKE 'A%';

SELECT *
FROM patients
WHERE last_name LIKE '%a%';

-- UPDATE
UPDATE appointments
SET status = 'Completed'
WHERE appointment_id = 1;

SELECT appointment_id, status
FROM appointments
WHERE appointment_id = 1;

-- DELETE
INSERT INTO patients
(first_name, last_name, date_of_birth, gender, email, phone, address)
VALUES
('Test', 'Patient', '2000-01-01', 'Male', 'test.patient@example.com', '4915222999999', 'Test Address');

DELETE FROM patients
WHERE email = 'test.patient@example.com';

SELECT * FROM patients;












