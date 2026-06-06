CREATE UNIQUE INDEX unique_active_bed
ON admissions(bed_id)
WHERE discharge_date IS NULL;

CREATE INDEX idx_appointments_doctor
ON appointments(doctor_id);

CREATE INDEX idx_appointments_patient
ON appointments(patient_id);

CREATE INDEX idx_admissions_patient
ON admissions(patient_id);

CREATE INDEX idx_bills_patient
ON bills(patient_id);