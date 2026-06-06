-- enum_types

CREATE TYPE room_type AS ENUM (
    'general_ward',
    'private_room',
    'semi_private_room',
    'icu',
    'ccu',
    'emergency_room',
    'operation_theatre'
);

CREATE TYPE gender_enum AS ENUM (
    'male',
	'female',
	'others'
);

CREATE TYPE doctor_role AS ENUM (
    'consultant',
    'specialist',
    'surgeon',
    'resident',
    'general_physician',
    'head_of_department',
    'trainee'
);

CREATE TYPE paramedic_role AS ENUM (
    'emergency_medical_technician',
    'ambulance_attendant',
    'nurse_assistant',
    'ward_boy',
    'lab_technician',
    'radiology_technician',
    'pharmacy_assistant',
    'operation_theatre_assistant'
);

CREATE TYPE appointment_status AS ENUM (
	'scheduled',
	'canceled',
	'completed'
);

CREATE TYPE admission_status AS ENUM (
	'admitted',
	'discharged'
);

CREATE TYPE bed_availability AS ENUM (
	'available',
	'occupied'
);

CREATE TYPE bill_status AS ENUM (
    'unpaid',
    'partially_paid',
    'paid',
    'cancelled'
);

-- Table schemas
CREATE TABLE departments (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE specializations (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE rooms (
	id SERIAL PRIMARY KEY,
	room_number VARCHAR(20) UNIQUE NOT NULL,
	type room_type NOT NULL
);

CREATE TABLE beds (
	id SERIAL PRIMARY KEY,
	room_id INT NOT NULL REFERENCES rooms(id) ON DELETE CASCADE,
	bed_number VARCHAR(20) NOT NULL,
	status bed_availability NOT NULL DEFAULT 'available',
	UNIQUE(room_id, bed_number)
);

CREATE TABLE patients (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	address TEXT NOT NULL,
	age SMALLINT CHECK (age>0) NOT NULL,
	gender gender_enum NOT NULL,
	phone VARCHAR(15) UNIQUE
);

CREATE TABLE doctors (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	address TEXT NOT NULL,
	phone VARCHAR(15) UNIQUE,
	department_id INT NOT NULL REFERENCES departments(id),
	role doctor_role NOT NULL
);

CREATE TABLE doctor_specializations (
	doctor_id INTEGER REFERENCES doctors(id) ON DELETE CASCADE,
	specialization_id INTEGER REFERENCES specializations(id) ON DELETE CASCADE,
	PRIMARY KEY(doctor_id, specialization_id)
);

CREATE TABLE paramedics (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role paramedic_role NOT NULL,
    phone VARCHAR(15)
);

CREATE TABLE appointments (
	id SERIAL PRIMARY KEY,
	patient_id INTEGER NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
	doctor_id INTEGER NOT NULL REFERENCES doctors(id) ON DELETE CASCADE,
	appointment_date DATE NOT NULL,
	appointment_time TIME NOT NULL,
	reason TEXT,
	status appointment_status NOT NULL DEFAULT 'scheduled',
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	UNIQUE (doctor_id, appointment_date, appointment_time)
);

CREATE TABLE admissions (
	id SERIAL PRIMARY KEY,
	patient_id INTEGER NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
	doctor_id INTEGER NOT NULL REFERENCES doctors(id) ON DELETE CASCADE,
	bed_id INTEGER NOT NULL REFERENCES beds(id),
	admission_date DATE NOT NULL,
	discharge_date DATE,
	reason TEXT,
	diagnosis TEXT,
	status admission_status NOT NULL DEFAULT 'admitted',
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	CONSTRAINT date_logic
	CHECK (discharge_date IS NULL OR discharge_date >= admission_date)
);

CREATE TABLE medicines (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT
);

CREATE TABLE prescriptions (
	id SERIAL PRIMARY KEY,
	patient_id INTEGER NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
	doctor_id INTEGER NOT NULL REFERENCES doctors(id) ON DELETE CASCADE,
	admission_id INTEGER REFERENCES admissions(id) ON DELETE CASCADE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE prescription_medicines (
	prescription_id INTEGER NOT NULL REFERENCES prescriptions(id) ON DELETE CASCADE,
	medicine_id INTEGER NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
	dosage VARCHAR(50),
	duration VARCHAR(50),
	PRIMARY KEY (prescription_id, medicine_id)
);

CREATE TABLE lab_tests (
    id SERIAL PRIMARY KEY,
    test_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE lab_orders (
    id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    doctor_id INT NOT NULL REFERENCES doctors(id) ON DELETE CASCADE,
    test_id INT NOT NULL REFERENCES lab_tests(id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE lab_results (
    id SERIAL PRIMARY KEY,
    lab_order_id INT NOT NULL REFERENCES lab_orders(id) ON DELETE CASCADE,
    result TEXT,
    result_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE bills (
    id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    admission_id INT REFERENCES admissions(id) ON DELETE CASCADE,
    total_amount NUMERIC(10,2) NOT NULL,
    status bill_status NOT NULL DEFAULT 'unpaid',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	CHECK (total_amount >= 0)
);

CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    bill_id INT NOT NULL REFERENCES bills(id) ON DELETE CASCADE,
    amount NUMERIC(10,2) NOT NULL,
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	CHECK (amount > 0)
);

CREATE TABLE insurance_claims (
    id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    bill_id INT NOT NULL REFERENCES bills(id) ON DELETE CASCADE,
    claim_status VARCHAR(20) DEFAULT 'pending',
    claim_amount NUMERIC(10,2) CHECK (claim_amount >= 0)
);