CREATE VIEW active_admissions AS
SELECT * 
FROM admissions
WHERE discharge_date is NULL;

CREATE VIEW doctor_schedule AS
SELECT
    d.first_name,
    d.last_name,
    a.appointment_date,
    a.appointment_time
FROM appointments a
JOIN doctors d
ON a.doctor_id = d.id;