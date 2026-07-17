create database hospital;
use hospital;

CREATE TABLE patients (
 patient_id INT PRIMARY KEY AUTO_INCREMENT,
 p_name VARCHAR(100) NOT NULL,
 age INT,
 gender VARCHAR(10),
 phone VARCHAR(15) UNIQUE
);
describe patients;

insert into patients (p_name, age, gender,phone) values
("Karan", 25, "M",1234567890),
("Sanju", 28, "M",1246567890),
("Sita", 30, "F",984567890),
("Niraj", 35, "M",4534567890),
("Kajal", 20, "F",9834567890);

select * from patients;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE doctors (
 doctor_id INT PRIMARY KEY AUTO_INCREMENT,
 d_name VARCHAR(100),
 specialization VARCHAR(100),
 consultation_fee DECIMAL(10,2)
);
describe doctors;

insert into doctors(d_name, specialization, consultation_fee) values
('Dr. Amit Sharma', 'Cardiologist', 800.00),
('Dr. Neha Verma', 'Dermatologist', 600.00),
('Dr. Rahul Singh', 'Neurologist', 1000.00),
('Dr. Priya Gupta', 'Orthopedic', 700.00);

select * from doctors;

CREATE TABLE appointments (
 apt_id INT PRIMARY KEY AUTO_INCREMENT,
 patient_id INT,
 doctor_id INT,
 apt_date DATE,
 apt_status VARCHAR(20),
 FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
 FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
describe appointments;

INSERT INTO appointments (patient_id, doctor_id, apt_date, apt_status)
VALUES
(1, 1, '2026-07-01', 'Booked'),
(2, 2, '2026-07-02', 'Completed'),
(3, 1, '2026-07-03', 'Pending'),
(4, 3, '2026-07-04', 'Cancelled'),
(5, 2, '2026-07-05', 'Booked');

select * from appointments;

CREATE TABLE treatments (
 treatment_id INT PRIMARY KEY AUTO_INCREMENT,
 appointment_id INT,
 description TEXT,
 cost DECIMAL(10,2),
 FOREIGN KEY (appointment_id) REFERENCES appointments(apt_id)
);
describe treatments;
INSERT INTO treatments (appointment_id, description, cost)
VALUES
(1, 'Blood test and general checkup', 1500.00),
(2, 'Skin allergy treatment and medicines', 2500.00),
(3, 'MRI scan and consultation', 5000.00),
(4, 'Fracture treatment and plaster', 3000.00),
(5, 'Regular health checkup', 1200.00);

select * from treatments;

CREATE TABLE bills (
 bill_id INT PRIMARY KEY AUTO_INCREMENT,
 patient_id INT,
 total_amount DECIMAL(10,2),
 bill_date DATE,
 FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO bills (patient_id, total_amount, bill_date)
VALUES
(1, 500.00, '2026-06-01'),
(2, 1200.00, '2026-06-02'),
(3, 800.00, '2026-06-03'),
(4, 2500.00, '2026-06-04'),
(5, 1500.00, '2026-06-05'),
(1, 700.00, '2026-06-10'),
(2, 1800.00, '2026-06-12'),
(3, 1000.00, '2026-06-15'),
(4, 3000.00, '2026-06-18'),
(5, 900.00, '2026-06-20');

select * from bills;

## Basic
## 1. List all patients
select * from patients;

## 2. Show all doctors with specialization = 'Cardiologist' 
select * from doctors where specialization ="cardiologist" ;


## Intermediate
## 3. Display all appointments with patient and doctor names
SELECT 
    appointments.apt_id,
    patients.p_name AS patient_name,
    doctors.d_name AS doctor_name,
    appointments.apt_date,
    appointments.apt_status
FROM appointments
JOIN patients 
ON appointments.patient_id = patients.patient_id
JOIN doctors
ON appointments.doctor_id = doctors.doctor_id;

## 4. Find total number of appointments per doctor 
SELECT 
    doctors.d_name AS doctor_name,
    COUNT(appointments.apt_id) AS total_appointments
FROM doctors
JOIN appointments
ON doctors.doctor_id = appointments.doctor_id
GROUP BY doctors.d_name;

## Advanced
## 5. Find total revenue generated per doctor
SELECT 
    doctors.d_name AS doctor_name,
    SUM(treatments.cost) AS total_revenue
FROM doctors
JOIN appointments
ON doctors.doctor_id = appointments.doctor_id
JOIN treatments
ON appointments.apt_id = treatments.appointment_id
GROUP BY doctors.d_name;

## 6. Find patients who never booked an appointment
SELECT 
    patients.p_name AS patient_name
FROM patients
LEFT JOIN appointments
ON patients.patient_id = appointments.patient_id
WHERE appointments.apt_id IS NULL;

SELECT 
    patients.p_name AS patient_name,
    SUM(treatments.cost) AS total_bill
FROM patients
JOIN appointments
ON patients.patient_id = appointments.patient_id
JOIN treatments
ON appointments.apt_id = treatments.appointment_id
GROUP BY patients.p_name
ORDER BY total_bill DESC
LIMIT 3;

## 7. Get top 3 highest billing patients 
SELECT
    p.p_name,
    SUM(b.total_amount) AS total_bill
FROM patients p
JOIN bills b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.p_name
ORDER BY total_bill DESC
LIMIT 3;


## Advanced Logic
## 8. Create a view: doctor_revenue_summary
CREATE VIEW doctor_revenue_summary AS
SELECT
    doctor_id,
    d_name,
    SUM(b.total_amount) AS total_revenue
FROM doctors d
JOIN bills b
ON d.doctor_id = doctor_id
GROUP BY d.doctor_id, d_name;

select * from doctors;

## 9. Create a trigger to auto-add treatment cost into bill
DELIMITER $$

CREATE TRIGGER trg_add_treatment_cost
AFTER INSERT ON treatments
FOR EACH ROW
BEGIN
    UPDATE bills b
    JOIN appointments a
        ON b.patient_id = a.patient_id
    SET b.total_amount = b.total_amount + NEW.cost
    WHERE a.appointment_id = NEW.appointment_id;
END$$

DELIMITER ;

select* from bills;

## 10. Create a stored procedure to book appointment
DELIMITER $$

CREATE PROCEDURE BookAppointment(
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_appointment_date DATE,
    IN p_status VARCHAR(20)
)
BEGIN
    INSERT INTO appointments
    (patient_id, doctor_id, appointment_date, status)
    VALUES
    (p_patient_id, p_doctor_id, p_appointment_date, p_status);
END$$

DELIMITER ;
select* from appointments;



