INSERT INTO departments (name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Emergency Medicine'),
('Radiology');

INSERT INTO doctors (first_name, last_name, address, phone, department_id, role)
VALUES
('Ahmed', 'Khan', 'Rawalpindi', '03001111111', 1, 'consultant'),
('Sara', 'Ali', 'Islamabad', '03002222222', 2, 'specialist'),
('Usman', 'Tariq', 'Lahore', '03003333333', 5, 'surgeon');

INSERT INTO patients (first_name, last_name, address, age, gender, phone)
VALUES
('Ali', 'Hassan', 'Rawalpindi', 30, 'male', '03110000001'),
('Ayesha', 'Khan', 'Islamabad', 25, 'female', '03110000002'),
('Bilal', 'Ahmed', 'Lahore', 45, 'male', '03110000003'),
('Fatima', 'Noor', 'Karachi', 60, 'female', '03110000004'),
('Zain', 'Malik', 'Peshawar', 20, 'male', '03110000005');

INSERT INTO rooms (room_number, type)
VALUES
('ICU-101', 'icu'),
('GW-201', 'general_ward'),
('PR-301', 'private_room');

INSERT INTO beds (room_id, bed_number)
VALUES
(1, 'ICU-B1'),
(1, 'ICU-B2'),
(2, 'GW-B1'),
(2, 'GW-B2'),
(2, 'GW-B3'),
(3, 'PR-B1');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, reason, status)
VALUES
(1, 1, '2026-06-10', '10:00', 'Chest pain', 'scheduled'),
(2, 2, '2026-06-11', '11:00', 'Headache', 'completed'),
(3, 1, '2026-06-12', '09:30', 'Follow-up', 'scheduled'),
(4, 3, '2026-06-13', '14:00', 'Emergency check', 'scheduled');

INSERT INTO admissions (patient_id, doctor_id, bed_id, admission_date, reason, diagnosis, status)
VALUES
(1, 1, 1, '2026-06-01', 'Heart issue', 'Cardiac observation', 'admitted'),
(2, 2, 3, '2026-06-02', 'Migraine', 'Neurological check', 'discharged'),
(3, 1, 2, '2026-06-03', 'Chest pain', 'Angina suspected', 'admitted');

INSERT INTO medicines (name, description)
VALUES
('Paracetamol', 'Pain reliever'),
('Amoxicillin', 'Antibiotic'),
('Ibuprofen', 'Anti-inflammatory'),
('Insulin', 'Diabetes control'),
('Azithromycin', 'Antibiotic');

INSERT INTO prescriptions (patient_id, doctor_id, admission_id)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 1, 3);

INSERT INTO prescription_medicines (prescription_id, medicine_id, dosage, duration)
VALUES
(1, 1, '500mg', '5 days'),
(1, 2, '250mg', '3 days'),
(2, 3, '200mg', '4 days'),
(3, 1, '500mg', '7 days');

INSERT INTO lab_tests (test_name)
VALUES
('Blood Test'),
('MRI Scan'),
('X-Ray'),
('CT Scan');

INSERT INTO lab_orders (patient_id, doctor_id, test_id)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 1, 3);

INSERT INTO lab_results (lab_order_id, result)
VALUES
(1, 'Normal'),
(2, 'Minor issue detected'),
(3, 'Fracture ruled out');

INSERT INTO bills (patient_id, admission_id, total_amount, status)
VALUES
(1, 1, 5000.00, 'unpaid'),
(2, 2, 3000.00, 'paid'),
(3, 3, 7000.00, 'partially_paid');

INSERT INTO payments (bill_id, amount, payment_method)
VALUES
(2, 3000.00, 'cash'),
(3, 2000.00, 'card');


