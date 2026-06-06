# 🏥 Hospital Management System - System Design

## 📌 1. Project Overview

This Hospital Management System is a relational database designed using PostgreSQL to simulate real-world hospital operations. It manages patients, doctors, appointments, admissions, bed allocation, laboratory tests, prescriptions, and billing.

The system ensures data integrity, normalization, and automation of key workflows using relational constraints, triggers, and views.

---

## 🎯 2. Objectives

The main objectives of this system are:

- To manage hospital operations in a structured and efficient way
- To maintain consistent and normalized patient and doctor records
- To automate bed allocation and release processes
- To prevent scheduling conflicts for doctors
- To automate billing creation during patient admission
- To ensure scalability using relational database design principles

---

## 🧩 3. Core Modules

### 👤 Patient Management
Handles patient registration and stores demographic details such as name, age, gender, contact information, and address. Patients are linked to appointments, admissions, prescriptions, and billing.

### 👨‍⚕️ Doctor Management
Stores doctor profiles, including specialization, department, role, and contact information. Doctors are assigned to appointments, admissions, and lab orders.

### 📅 Appointment System
Manages scheduling between patients and doctors. Ensures that a doctor cannot have overlapping appointments at the same date and time.

### 🏥 Admission System
Handles inpatient records including admission date, discharge date, diagnosis, assigned doctor, and bed allocation.

### 🛏️ Bed & Room Management
Tracks hospital rooms and beds. Bed availability is automatically updated using triggers when patients are admitted or discharged.

### 💰 Billing System
Automatically generates billing records when a patient is admitted. Tracks payments and supports partial or full settlement.

### 🧪 Laboratory System
Manages lab test orders and results linked to patients and doctors.

---

## 🔄 4. System Workflow

The typical workflow of the system is as follows:

1. A patient books an appointment with a doctor  
2. The doctor evaluates the patient  
3. If required, the patient is admitted to the hospital  
4. A bed is assigned automatically  
5. A billing record is generated upon admission  
6. Lab tests may be ordered during treatment  
7. Upon discharge, the bed is released automatically  
8. Payments are recorded against the bill  

---

## ⚙️ 5. Database Design Principles

This system follows strong database design principles:

- Fully normalized schema (up to 3NF)
- Primary and foreign key relationships for data integrity
- ENUM types for controlled and consistent data values
- Composite keys for many-to-many relationships
- CHECK constraints for data validation
- Indexed fields for performance optimization
- Triggers for automating business logic

---

## 🔁 6. Automation Layer (Triggers)

The system uses PostgreSQL triggers to automate hospital operations:

- Bed status is updated automatically when a patient is admitted  
- Bed is released automatically when a patient is discharged  
- Billing records are automatically created upon patient admission  

This reduces manual intervention and ensures consistency across the system.

---

## 🧠 7. Key Design Decisions

- Beds are managed independently from admissions to avoid data redundancy  
- Appointments are restricted using a unique constraint on doctor, date, and time  
- Billing is separated from admissions to allow flexible financial extensions  
- ENUM types are used to enforce controlled system states (e.g., appointment status, bed availability)

---

## 📊 8. Entity Relationship Summary

The system is built around the following relationships:

- Patients → Appointments → Doctors  
- Patients → Admissions → Beds → Rooms  
- Patients → Bills → Payments  
- Doctors → Prescriptions → Medicines  
- Doctors → Lab Orders → Lab Results  
- Doctors → Departments  

---

## 🚀 9. Future Improvements

This system can be extended further with:

- Role-based authentication system  
- REST API layer using FastAPI or Node.js  
- Frontend dashboard using React  
- Advanced billing (ICU charges, per-day cost tracking)  
- Audit logging system for all transactions  
- Real-time bed tracking dashboard  

---

## 🛠️ 10. Tech Stack

- PostgreSQL  
- SQL  
- PL/pgSQL (Triggers & Functions)  
- pgAdmin (Database Management)  

---

## 📌 Conclusion

This project demonstrates a real-world hospital database system with strong relational design, automation, and scalable architecture. It reflects practical backend engineering concepts used in production-level systems.