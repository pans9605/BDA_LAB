create database healthcare;
use healthcare;

create table patient(
patient_id INT PRIMARY KEY,
first_name varchar(30) not null,
last_name varchar(30),
gender varchar(10),
dob date,
phone varchar(15),
address varchar(100),
blood_group varchar(5)
);

CREATE TABLE lab_records (
    lab_id INT PRIMARY KEY,
    patient_id INT,
    test_name VARCHAR(50),
    test_date DATE,
    result VARCHAR(100),
    doctor_name VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE medical_images (
    image_id INT PRIMARY KEY,
    patient_id INT,
    image_type VARCHAR(30),      -- X-ray, MRI, CT Scan
    image_date DATE,
    image_path VARCHAR(255),     -- path where image is stored
    remarks VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

show tables;

INSERT INTO patient VALUES
(1, 'Riya', 'Sharma', 'Female', '2002-05-10', '9876543210', 'Delhi', 'O+'),
(2, 'Aman', 'Verma', 'Male', '1998-11-22', '9123456789', 'Mumbai', 'B+'),
(3, 'Neha', 'Singh', 'Female', '2001-02-15', '9988776655', 'Pune', 'A+'),
(4, 'Rahul', 'Mehta', 'Male', '1995-07-30', '9090909090', 'Ahmedabad', 'AB+'),
(5, 'Kavya', 'Iyer', 'Female', '2003-09-18', '8899776655', 'Chennai', 'O-');

INSERT INTO lab_records VALUES
(101, 1, 'Blood Test', '2026-01-20', 'Normal', 'Dr. Mehta'),
(102, 2, 'Urine Test', '2026-01-21', 'Mild Infection', 'Dr. Rao'),
(103, 3, 'Thyroid Test', '2026-01-22', 'TSH High', 'Dr. Gupta'),
(104, 4, 'Blood Sugar', '2026-01-23', 'Diabetic', 'Dr. Patel'),
(105, 5, 'Vitamin D Test', '2026-01-24', 'Deficient', 'Dr. Nair');

INSERT INTO medical_images VALUES
(201, 1, 'X-Ray', '2026-01-21', '/images/xray_riya.png', 'Chest clear'),
(202, 2, 'MRI', '2026-01-22', '/images/mri_aman.png', 'Minor disc bulge'),
(203, 3, 'CT Scan', '2026-01-23', '/images/ct_neha.png', 'No abnormalities'),
(204, 4, 'X-Ray', '2026-01-24', '/images/xray_rahul.png', 'Fracture detected'),
(205, 5, 'Ultrasound', '2026-01-25', '/images/us_kavya.png', 'Normal scan');


SELECT * FROM patient;
SELECT * FROM lab_records;
SELECT * FROM medical_images;

SELECT 
    p.first_name,
    p.last_name,
    l.test_name,
    l.result,
    m.image_type,
    m.image_path
FROM patient p
JOIN lab_records l ON p.patient_id = l.patient_id
JOIN medical_images m ON p.patient_id = m.patient_id;

SELECT gender, COUNT(*) AS count
FROM patient
GROUP BY gender;

SELECT blood_group, COUNT(*) AS patients
FROM patient
GROUP BY blood_group
ORDER BY patients DESC;

SELECT test_name, COUNT(*) AS frequency
FROM lab_records
GROUP BY test_name
ORDER BY frequency DESC
LIMIT 1;

SELECT doctor_name, COUNT(*) AS tests_done
FROM lab_records
GROUP BY doctor_name;

SELECT image_type, COUNT(*) AS usage_count
FROM medical_images
GROUP BY image_type
ORDER BY usage_count DESC;

SELECT COUNT(DISTINCT l.patient_id) AS patients_with_full_records
FROM lab_records l
JOIN medical_images m ON l.patient_id = m.patient_id;

SELECT 
    p.patient_id,
    p.first_name,
    COUNT(DISTINCT l.lab_id) AS lab_tests,
    COUNT(DISTINCT m.image_id) AS images_taken
FROM patient p
LEFT JOIN lab_records l ON p.patient_id = l.patient_id
LEFT JOIN medical_images m ON p.patient_id = m.patient_id
GROUP BY p.patient_id, p.first_name;
