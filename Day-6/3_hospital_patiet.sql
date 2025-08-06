CREATE TABLE departments (department_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE doctors (doctor_id INT PRIMARY KEY, name VARCHAR(100), department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id));
CREATE TABLE patients (patient_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE medications (
    medication_id INT PRIMARY KEY,
    patient_id INT,
    name VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
CREATE INDEX idx_appointment_date ON appointments(appointment_date);
CREATE INDEX idx_patient_id ON appointments(patient_id);
CREATE INDEX idx_doctor_id ON appointments(doctor_id);
EXPLAIN SELECT * FROM appointments WHERE patient_id = 1;
SELECT patient_id, COUNT(*) AS visit_count FROM appointments GROUP BY patient_id ORDER BY visit_count DESC LIMIT 5;
CREATE VIEW patient_dashboard AS
SELECT a.patient_id, d.name AS doctor, dept.name AS department, COUNT(*) AS visits
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN departments dept ON d.department_id = dept.department_id
GROUP BY a.patient_id;
SELECT * FROM appointments WHERE patient_id = 1 ORDER BY appointment_date DESC LIMIT 5;
