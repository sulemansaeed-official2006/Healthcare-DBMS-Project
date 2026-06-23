Quick Setup Steps
1. Prerequisites
Install Microsoft SQL Server (2019 or later)

Install SQL Server Management Studio (SSMS)

2. Clone or Download
bash
git clone https://github.com/yourusername/Hospital-Management-System-DBMS.git
3. Open SQL File
Launch SQL Server Management Studio (SSMS)

Click File → Open → File

Navigate to SmartHospitalProject.sql

Click Open

4. Execute the Script
Ensure you're connected to your SQL Server instance

Press F5 or click Execute button

The script will automatically:

Create database Hospital_Management_System

Create all 7 tables

Insert 50+ records in each table

Create triggers, stored procedures, and views

5. Verify Installation
sql
-- Check database exists
SELECT name FROM sys.databases WHERE name = 'Hospital_Management_System';

-- Check data count
SELECT COUNT(*) FROM doctors;
SELECT COUNT(*) FROM patients;
SELECT COUNT(*) FROM rooms;
6. Test the System
sql
-- View current room allocations
SELECT * FROM vw_current_allocations;

-- Check billing summary
SELECT * FROM vw_billing_summary;

-- Admit a patient
EXEC AdmitPatient @patient_id = 1, @room_id = 10, @allocation_date = '2025-06-23';

-- Discharge a patient
EXEC DischargePatient @allocation_id = 1, @release_date = '2025-06-25';

-- Get billing for a patient
EXEC GetBillingSummary @patient_id = 1;
7. Explore Data
sql
-- Use the database
USE Hospital_Management_System;

-- View all tables
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM appointments;
SELECT * FROM prescriptions;
SELECT * FROM billing;
SELECT * FROM rooms;
SELECT * FROM room_allocations;
8. Sample Queries to Try
sql
-- Find all available rooms
SELECT room_number, room_type FROM rooms WHERE is_occupied = 0;

-- Get patient appointment history
SELECT p.name, d.name AS Doctor, a.appointment_date, a.reason
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 1;

-- Total billing per patient
SELECT p.name, SUM(b.total_amount) AS TotalBill
FROM billing b
JOIN patients p ON b.patient_id = p.patient_id
GROUP BY p.name;
9. Troubleshooting
If you get permission errors, run SSMS as Administrator

If database already exists, either drop it first or use different name

Check SQL Server services are running (SQL Server, SQL Server Agent)

10. Clean Up (Optional)
sql
-- Delete everything
DROP DATABASE Hospital_Management_System;
