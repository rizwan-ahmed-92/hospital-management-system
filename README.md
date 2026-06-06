# 🏥 Hospital Management System (PostgreSQL)

A fully normalized relational database system designed to simulate real-world hospital operations including patient management, doctor scheduling, admissions, billing, lab tests, and automated bed allocation.

---

## 🚀 Features

### 👤 Patient & Doctor Management

* Patient records with demographics
* Doctor profiles with departments and roles
* Many-to-many doctor specializations

### 📅 Appointment System

* Doctor-patient scheduling system
* Conflict prevention using unique constraints

### 🛏️ Bed & Admission Management

* Room and bed allocation system
* Real-time bed availability tracking
* Automatic bed release using triggers

### 💊 Medical Module

* Prescriptions linked to doctors and patients
* Medicine tracking system
* Lab test ordering and results tracking

### 💰 Billing System

* Patient billing and payments
* Insurance claim tracking
* Financial integrity constraints

---

## ⚙️ Advanced Database Concepts Used

* Fully normalized schema (3NF)
* ENUM types for controlled values
* Foreign key relationships
* Composite primary keys
* CHECK constraints for data validation
* Partial unique index for active bed allocation
* Views for simplified querying
* Triggers for automation (bed occupancy management)

---

## 🧠 Key Business Logic

* A doctor cannot have overlapping appointments
* A bed can only be assigned to one active patient at a time
* Discharged patients automatically free up beds via trigger
* Admissions enforce valid date logic (discharge ≥ admission)

---

## 🧱 Database Design

* Patients ↔ Appointments (1:M)
* Doctors ↔ Appointments (1:M)
* Patients ↔ Admissions (1:M)
* Doctors ↔ Specializations (M:M)
* Admissions ↔ Beds (M:1)

---

## ⚡ Tech Stack

* PostgreSQL
* SQL
* PL/pgSQL (Triggers & Functions)

---

## 📁 Project Structure

See `/database` folder for:

* schema.sql
* seed_data.sql
* views.sql
* indexes.sql
* triggers.sql



---

## 📌 Learning Outcome

This project helped me understand:

* Relational database design
* Real-world business rule enforcement in SQL
* Performance optimization using indexing
* Automation using triggers
* Scalable schema design

---

## 📬 Feedback

Feedback and suggestions are welcome.
