
-- Step 1: Create Database
CREATE DATABASE Hospital_Management_System;

USE Hospital_Management_System;

-- Step 2: Table Definitions

-- Doctors Table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    experience_years INT
);

-- Patients Table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    admission_date DATE
);

-- Rooms Table
CREATE TABLE rooms (
    room_id INT PRIMARY KEY IDENTITY(1,1),
    room_number VARCHAR(10) UNIQUE,
    room_type VARCHAR(20),
    is_occupied BIT DEFAULT 0
);

-- Room Allocations Table
CREATE TABLE room_allocations (
    allocation_id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT,
    room_id INT,
    allocation_date DATE,
    release_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- Appointments Table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    reason TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Prescriptions Table
CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY IDENTITY(1,1),
    appointment_id INT,
    medicine_name VARCHAR(100),
    dosage VARCHAR(50),
    duration VARCHAR(50),
    notes TEXT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Billing Table
CREATE TABLE billing (
    bill_id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT,
    room_charges DECIMAL(10, 2),
    doctor_fee DECIMAL(10, 2),
    medicine_cost DECIMAL(10, 2),
    total_amount AS (room_charges + doctor_fee + medicine_cost) PERSISTED,
    billing_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

--doctors data:

INSERT INTO doctors (name, specialization, phone, email, experience_years)
VALUES
('Dr. Ali Raza', 'Cardiologist', '03001234567', 'ali.raza@hospital.pk', 12),
('Dr. Sana Iqbal', 'Dermatologist', '03214567890', 'sana.iqbal@hospital.pk', 8),
('Dr. Haseeb Khan', 'Neurologist', '03329874561', 'haseeb.khan@hospital.pk', 15),
('Dr. Mehwish Akram', 'Orthopedic', '03451239876', 'mehwish.akram@hospital.pk', 6),
('Dr. Asad Jamil', 'ENT Specialist', '03021231234', 'asad.jamil@hospital.pk', 10),
('Dr. Rabia Tariq', 'Pediatrician', '03139876543', 'rabia.tariq@hospital.pk', 7),
('Dr. Umair Zafar', 'General Physician', '03335551234', 'umair.zafar@hospital.pk', 18),
('Dr. Hina Saeed', 'Psychiatrist', '03419993333', 'hina.saeed@hospital.pk', 9),
('Dr. Adeel Shah', 'Gynecologist', '03007778888', 'adeel.shah@hospital.pk', 20),
('Dr. Fariha Nazir', 'Urologist', '03223334444', 'fariha.nazir@hospital.pk', 11),

('Dr. Noman Ali', 'Cardiologist', '03003459876', 'noman.ali@hospital.pk', 14),
('Dr. Iqra Farooq', 'Dermatologist', '03455551234', 'iqra.farooq@hospital.pk', 5),
('Dr. Waleed Baig', 'Neurologist', '03008887766', 'waleed.baig@hospital.pk', 17),
('Dr. Sara Qureshi', 'Orthopedic', '03214445566', 'sara.qureshi@hospital.pk', 4),
('Dr. Kamran Saeed', 'ENT Specialist', '03121112222', 'kamran.saeed@hospital.pk', 13),
('Dr. Areeba Javed', 'Pediatrician', '03330009999', 'areeba.javed@hospital.pk', 6),
('Dr. Hamza Rauf', 'General Physician', '03006668888', 'hamza.rauf@hospital.pk', 10),
('Dr. Maham Siddiqui', 'Psychiatrist', '03215554433', 'maham.siddiqui@hospital.pk', 8),
('Dr. Bilal Qazi', 'Gynecologist', '03450001122', 'bilal.qazi@hospital.pk', 22),
('Dr. Zainab Hassan', 'Urologist', '03120007766', 'zainab.hassan@hospital.pk', 7),
('Dr. Yasir Anwar', 'Cardiologist', '03007894561', 'yasir.anwar@hospital.pk', 12),
('Dr. Afshan Tariq', 'Dermatologist', '03451112233', 'afshan.tariq@hospital.pk', 9),
('Dr. Saad Shaikh', 'Neurologist', '03218889900', 'saad.shaikh@hospital.pk', 14),
('Dr. Fiza Aslam', 'Orthopedic', '03122223334', 'fiza.aslam@hospital.pk', 11),
('Dr. Hashim Nawaz', 'ENT Specialist', '03338882211', 'hashim.nawaz@hospital.pk', 19),
('Dr. Zoya Rehman', 'Pediatrician', '03456667777', 'zoya.rehman@hospital.pk', 4),
('Dr. Ahsan Iqbal', 'General Physician', '03005553366', 'ahsan.iqbal@hospital.pk', 20),
('Dr. Maria Shabbir', 'Psychiatrist', '03219996655', 'maria.shabbir@hospital.pk', 7),
('Dr. Osama Tariq', 'Gynecologist', '03126661122', 'osama.tariq@hospital.pk', 16),
('Dr. Fatima Noor', 'Urologist', '03418880000', 'fatima.noor@hospital.pk', 9),
('Dr. Salman Haider', 'Cardiologist', '03004567899', 'salman.haider@hospital.pk', 15),
('Dr. Hira Shah', 'Dermatologist', '03216667788', 'hira.shah@hospital.pk', 3),
('Dr. Fahad Jameel', 'Neurologist', '03339992222', 'fahad.jameel@hospital.pk', 13),
('Dr. Noor Zehra', 'Orthopedic', '03414445555', 'noor.zehra@hospital.pk', 8),
('Dr. Imran Nazir', 'ENT Specialist', '03128889999', 'imran.nazir@hospital.pk', 21),
('Dr. Anum Khalid', 'Pediatrician', '03002221111', 'anum.khalid@hospital.pk', 10),
('Dr. Rizwan Baig', 'General Physician', '03214446677', 'rizwan.baig@hospital.pk', 11),
('Dr. Kiran Yousaf', 'Psychiatrist', '03411113333', 'kiran.yousaf@hospital.pk', 6),
('Dr. Wajiha Noor', 'Gynecologist', '03336660000', 'wajiha.noor@hospital.pk', 14),
('Dr. Shahbaz Ahmed', 'Urologist', '03129991122', 'shahbaz.ahmed@hospital.pk', 12),
('Dr. Areej Qamar', 'Cardiologist', '03457778888', 'areej.qamar@hospital.pk', 7),
('Dr. Moazzam Tariq', 'Dermatologist', '03007771122', 'moazzam.tariq@hospital.pk', 9),
('Dr. Mahnoor Jamil', 'Neurologist', '03128884444', 'mahnoor.jamil@hospital.pk', 10),
('Dr. Haris Shahid', 'Orthopedic', '03217779999', 'haris.shahid@hospital.pk', 8),
('Dr. Sana Aftab', 'ENT Specialist', '03334445555', 'sana.aftab@hospital.pk', 6),
('Dr. Irfan Qazi', 'Pediatrician', '03413337777', 'irfan.qazi@hospital.pk', 5),
('Dr. Amna Zubair', 'General Physician', '03001112233', 'amna.zubair@hospital.pk', 13),
('Dr. Danish Khan', 'Psychiatrist', '03212225555', 'danish.khan@hospital.pk', 18),
('Dr. Urooj Fatima', 'Gynecologist', '03417778888', 'urooj.fatima@hospital.pk', 9),
('Dr. Taimoor Niaz', 'Urologist', '03129990000', 'taimoor.niaz@hospital.pk', 10);

--Patients data:

INSERT INTO patients (name, gender, date_of_birth, phone, email, address, admission_date)
VALUES
('Ali Raza', 'Male', '1990-03-12', '03001234567', 'ali.raza@gmail.com', 'Model Town, Lahore', '2025-01-10'),
('Ayesha Noor', 'Female', '1995-06-23', '03111234567', 'ayesha.noor@gmail.com', 'Gulshan-e-Iqbal, Karachi', '2025-03-14'),
('Usman Tariq', 'Male', '1988-11-05', '03211234567', 'usman.tariq@yahoo.com', 'G-10, Islamabad', '2025-02-20'),
('Fatima Zahra', 'Female', '2000-02-17', '03451234567', 'fatima.zahra@hotmail.com', 'Satellite Town, Rawalpindi', '2025-04-02'),
('Hassan Javed', 'Male', '1992-08-09', '03012345678', 'hassan.javed@gmail.com', 'Peoples Colony, Faisalabad', '2025-01-25'),
('Mariam Shah', 'Female', '1999-10-01', '03332345678', 'mariam.shah@gmail.com', 'Cantt, Multan', '2025-05-12'),
('Bilal Qureshi', 'Male', '1985-07-19', '03021234567', 'bilal.q@gmail.com', 'Hayatabad, Peshawar', '2025-01-08'),
('Zainab Bukhari', 'Female', '1997-12-28', '03211239876', 'zainab.bukhari@live.com', 'Jinnah Road, Quetta', '2025-02-17'),
('Ahmed Khan', 'Male', '1991-04-05', '03401239876', 'ahmed.khan@gmail.com', 'Defence Road, Sialkot', '2025-03-19'),
('Hira Yousaf', 'Female', '1998-09-30', '03361239876', 'hira.yousaf@outlook.com', 'Wapda Town, Gujranwala', '2025-04-22'),

('Omar Saeed', 'Male', '1987-05-16', '03421231234', 'omar.saeed@gmail.com', 'Johar Town, Lahore', '2025-02-01'),
('Rida Abbas', 'Female', '1993-03-14', '03311235678', 'rida.abbas@hotmail.com', 'Nazimabad, Karachi', '2025-01-18'),
('Kashif Rauf', 'Male', '1984-12-25', '03241234588', 'k.rauf@yahoo.com', 'I-8, Islamabad', '2025-03-04'),
('Sana Malik', 'Female', '1996-01-11', '03011234889', 'sana.malik@gmail.com', 'Saddar, Rawalpindi', '2025-01-29'),
('Zeeshan Ali', 'Male', '1989-04-03', '03121234777', 'zeeshan.ali@gmail.com', 'Millat Town, Faisalabad', '2025-02-11'),
('Mishal Zubair', 'Female', '2001-07-22', '03431234999', 'mishal.zubair@gmail.com', 'Gulgasht, Multan', '2025-04-06'),
('Hamza Khalid', 'Male', '1994-10-15', '03331234500', 'hamza.khalid@live.com', 'University Town, Peshawar', '2025-03-10'),
('Lubna Shahid', 'Female', '1990-08-21', '03051234444', 'lubna.shahid@gmail.com', 'Quaidabad, Quetta', '2025-05-02'),
('Tariq Mehmood', 'Male', '1986-06-27', '03411234444', 'tariq.mehmood@outlook.com', 'Civil Lines, Sialkot', '2025-01-15'),
('Nimra Rehman', 'Female', '1992-11-18', '03131234999', 'nimra.rehman@hotmail.com', 'Peoples Colony, Gujranwala', '2025-04-17'),
('Imran Ghani', 'Male', '1995-09-13', '03081234566', 'imran.ghani@gmail.com', 'Garden Town, Lahore', '2025-03-22'),
('Sobia Anwar', 'Female', '1991-03-05', '03221234999', 'sobia.anwar@gmail.com', 'Korangi, Karachi', '2025-02-13'),
('Adeel Hussain', 'Male', '1983-10-29', '03481234566', 'adeel.hussain@gmail.com', 'F-7, Islamabad', '2025-01-20'),
('Zara Jameel', 'Female', '1999-12-19', '03321234988', 'zara.jameel@gmail.com', 'Chaklala Scheme, Rawalpindi', '2025-03-03'),
('Naveed Iqbal', 'Male', '1986-02-06', '03141234900', 'naveed.iqbal@yahoo.com', 'Gulberg, Faisalabad', '2025-04-14'),
('Kiran Saleem', 'Female', '1994-05-09', '03471234588', 'kiran.saleem@live.com', 'Shah Rukn-e-Alam, Multan', '2025-01-31'),
('Fahad Zia', 'Male', '1990-11-20', '03061234911', 'fahad.zia@gmail.com', 'University Road, Peshawar', '2025-02-22'),
('Tehmina Khalil', 'Female', '1997-06-01', '03231234577', 'tehmina.khalil@gmail.com', 'Sariab Road, Quetta', '2025-03-26'),
('Junaid Nazir', 'Male', '1988-01-23', '03381234566', 'junaid.nazir@hotmail.com', 'Rangpura, Sialkot', '2025-01-12'),
('Mehak Iqra', 'Female', '2002-08-08', '03111234566', 'mehak.iqra@outlook.com', 'Satellite Town, Gujranwala', '2025-05-05'),
('Saad Yousuf', 'Male', '1993-04-28', '03092234566', 'saad.yousuf@gmail.com', 'DHA, Lahore', '2025-02-08'),
('Nida Rasheed', 'Female', '1998-07-07', '03291234566', 'nida.rasheed@hotmail.com', 'Clifton, Karachi', '2025-04-20'),
('Waleed Arif', 'Male', '1987-09-14', '03491234566', 'waleed.arif@yahoo.com', 'F-10, Islamabad', '2025-01-27'),
('Komal Farooq', 'Female', '1995-03-11', '03391234566', 'komal.farooq@live.com', 'Dhoke Kala Khan, Rawalpindi', '2025-03-15'),
('Suleman Niazi', 'Male', '1984-12-01', '03121234566', 's.niazi@gmail.com', 'Jinnah Colony, Faisalabad', '2025-02-06'),
('Sana Younis', 'Female', '1991-01-04', '03481234577', 'sana.younis@gmail.com', 'Cantt, Multan', '2025-04-11'),
('Rizwan Khan', 'Male', '1982-05-18', '03001234566', 'rizwan.khan@gmail.com', 'Hayatabad Phase 3, Peshawar', '2025-02-27'),
('Maha Siddiq', 'Female', '1996-09-09', '03201234566', 'maha.siddiq@gmail.com', 'City Center, Quetta', '2025-01-16'),
('Yasir Mehmood', 'Male', '1989-06-23', '03421234566', 'yasir.mehmood@gmail.com', 'Model Town, Sialkot', '2025-03-29'),
('Nashit Bukhari', 'Male', '1993-10-05', '03301234566', 'nashit.bukhari@hotmail.com', 'Daska Road, Gujranwala', '2025-04-24'),
('Rabia Irfan', 'Female', '1990-12-12', '03431234566', 'rabia.irfan@gmail.com', 'Shadman, Lahore', '2025-01-05'),
('Taha Kamran', 'Male', '1985-08-31', '03131234566', 'taha.kamran@outlook.com', 'Shahrah-e-Faisal, Karachi', '2025-02-25'),
('Noor Fatima', 'Female', '1994-04-02', '03071234566', 'noor.fatima@yahoo.com', 'Blue Area, Islamabad', '2025-04-08'),
('Adnan Shabbir', 'Male', '1987-03-13', '03281234566', 'adnan.shabbir@gmail.com', 'Chaklala Garrison, Rawalpindi', '2025-03-01'),
('Nashwa Yousaf', 'Female', '1997-11-06', '03461234566', 'nashwa.yousaf@hotmail.com', 'Samundri Road, Faisalabad', '2025-02-18'),
('Zubair Haider', 'Male', '1986-07-17', '03361234566', 'zubair.haider@gmail.com', 'Bosan Road, Multan', '2025-04-27'),
('Hafsa Imran', 'Female', '1992-10-10', '03031234566', 'hafsa.imran@gmail.com', 'Ring Road, Peshawar', '2025-01-23'),
('Jibran Tariq', 'Male', '1988-02-22', '03171234566', 'jibran.tariq@yahoo.com', 'Airport Road, Quetta', '2025-03-18'),
('Aiman Sohail', 'Female', '1999-05-25', '03491234999', 'aiman.sohail@gmail.com', 'Paris Road, Sialkot', '2025-05-08'),
('Waqar Shah', 'Male', '1983-01-15', '03341234999', 'waqar.shah@live.com', 'Satellite Town, Gujranwala', '2025-01-11');

--Rooms data:

INSERT INTO rooms (room_number, room_type, is_occupied)
VALUES
('R101', 'General', 0),
('R102', 'General', 1),
('R103', 'General', 0),
('R104', 'General', 0),
('R105', 'General', 1),
('R106', 'General', 0),
('R107', 'General', 1),
('R108', 'General', 0),
('R109', 'General', 0),
('R110', 'General', 1),

('P201', 'Private', 0),
('P202', 'Private', 0),
('P203', 'Private', 1),
('P204', 'Private', 0),
('P205', 'Private', 1),
('P206', 'Private', 0),
('P207', 'Private', 0),
('P208', 'Private', 1),
('P209', 'Private', 0),
('P210', 'Private', 0),

('I301', 'ICU', 1),
('I302', 'ICU', 1),
('I303', 'ICU', 0),
('I304', 'ICU', 0),
('I305', 'ICU', 1),
('I306', 'ICU', 0),
('I307', 'ICU', 1),
('I308', 'ICU', 1),
('I309', 'ICU', 0),
('I310', 'ICU', 0),

('R111', 'General', 1),
('R112', 'General', 0),
('R113', 'General', 0),
('R114', 'General', 1),
('R115', 'General', 0),
('P211', 'Private', 1),
('P212', 'Private', 0),
('P213', 'Private', 1),
('P214', 'Private', 0),
('P215', 'Private', 1),

('I311', 'ICU', 1),
('I312', 'ICU', 0),
('I313', 'ICU', 0),
('I314', 'ICU', 1),
('I315', 'ICU', 1),
('I316', 'ICU', 0),
('R116', 'General', 0),
('R117', 'General', 1),
('R118', 'General', 1),
('R119', 'General', 0);

--Room_Allocation data:

INSERT INTO room_allocations (patient_id, room_id, allocation_date, release_date)
VALUES
(1, 1, '2025-01-01', '2025-01-05'),
(2, 2, '2025-01-02', '2025-01-07'),
(3, 3, '2025-01-03', NULL),
(4, 4, '2025-01-04', '2025-01-10'),
(5, 5, '2025-01-05', NULL),
(6, 6, '2025-01-06', '2025-01-09'),
(7, 7, '2025-01-07', NULL),
(8, 8, '2025-01-08', '2025-01-11'),
(9, 9, '2025-01-09', NULL),
(10, 10, '2025-01-10', '2025-01-15'),

(11, 11, '2025-01-11', '2025-01-17'),
(12, 12, '2025-01-12', NULL),
(13, 13, '2025-01-13', '2025-01-18'),
(14, 14, '2025-01-14', NULL),
(15, 15, '2025-01-15', '2025-01-20'),
(16, 16, '2025-01-16', '2025-01-21'),
(17, 17, '2025-01-17', NULL),
(18, 18, '2025-01-18', '2025-01-22'),
(19, 19, '2025-01-19', NULL),
(20, 20, '2025-01-20', '2025-01-24'),

(21, 21, '2025-01-21', '2025-01-25'),
(22, 22, '2025-01-22', NULL),
(23, 23, '2025-01-23', '2025-01-27'),
(24, 24, '2025-01-24', NULL),
(25, 25, '2025-01-25', '2025-01-29'),
(26, 26, '2025-01-26', NULL),
(27, 27, '2025-01-27', '2025-01-30'),
(28, 28, '2025-01-28', NULL),
(29, 29, '2025-01-29', '2025-02-01'),
(30, 30, '2025-01-30', NULL),

(31, 31, '2025-02-01', '2025-02-05'),
(32, 32, '2025-02-02', NULL),
(33, 33, '2025-02-03', '2025-02-08'),
(34, 34, '2025-02-04', NULL),
(35, 35, '2025-02-05', '2025-02-10'),
(36, 36, '2025-02-06', NULL),
(37, 37, '2025-02-07', '2025-02-12'),
(38, 38, '2025-02-08', NULL),
(39, 39, '2025-02-09', '2025-02-13'),
(40, 40, '2025-02-10', NULL),

(41, 41, '2025-02-11', '2025-02-16'),
(42, 42, '2025-02-12', NULL),
(43, 43, '2025-02-13', '2025-02-17'),
(44, 44, '2025-02-14', NULL),
(45, 45, '2025-02-15', '2025-02-20'),
(46, 46, '2025-02-16', '2025-02-21'),
(47, 47, '2025-02-17', NULL),
(48, 48, '2025-02-18', NULL),
(49, 49, '2025-02-19', '2025-02-23'),
(50, 50, '2025-02-20', NULL);

--Appointments data:

INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, reason)
VALUES
(1, 1, '2025-01-10', '09:00:00', 'Chest pain consultation'),
(2, 2, '2025-01-11', '09:30:00', 'Skin allergy checkup'),
(3, 3, '2025-01-12', '10:00:00', 'Migraine complaint'),
(4, 4, '2025-01-13', '10:30:00', 'Knee pain follow-up'),
(5, 5, '2025-01-14', '11:00:00', 'ENT infection'),
(6, 6, '2025-01-15', '11:30:00', 'Child vaccination'),
(7, 7, '2025-01-16', '12:00:00', 'General fever'),
(8, 8, '2025-01-17', '12:30:00', 'Anxiety treatment'),
(9, 9, '2025-01-18', '01:00:00', 'Pregnancy consultation'),
(10, 10, '2025-01-19', '01:30:00', 'Kidney pain'),

(11, 11, '2025-01-20', '09:15:00', 'Heart check-up'),
(12, 12, '2025-01-21', '09:45:00', 'Acne treatment'),
(13, 13, '2025-01-22', '10:15:00', 'Epilepsy review'),
(14, 14, '2025-01-23', '10:45:00', 'Fracture follow-up'),
(15, 15, '2025-01-24', '11:15:00', 'Sinus congestion'),
(16, 16, '2025-01-25', '11:45:00', 'Flu symptoms'),
(17, 17, '2025-01-26', '12:15:00', 'Therapy session'),
(18, 18, '2025-01-27', '12:45:00', 'Pregnancy follow-up'),
(19, 19, '2025-01-28', '01:15:00', 'Urological concern'),
(20, 20, '2025-01-29', '01:45:00', 'Cholesterol review'),

(21, 21, '2025-02-01', '09:00:00', 'ECG report analysis'),
(22, 22, '2025-02-02', '09:30:00', 'Skin rash'),
(23, 23, '2025-02-03', '10:00:00', 'Headache complaint'),
(24, 24, '2025-02-04', '10:30:00', 'Back pain'),
(25, 25, '2025-02-05', '11:00:00', 'Ear blockage'),
(26, 26, '2025-02-06', '11:30:00', 'Immunization'),
(27, 27, '2025-02-07', '12:00:00', 'Flu and cold'),
(28, 28, '2025-02-08', '12:30:00', 'Sleep disorder'),
(29, 29, '2025-02-09', '01:00:00', 'Gyne exam'),
(30, 30, '2025-02-10', '01:30:00', 'Urine infection'),

(31, 31, '2025-02-11', '09:15:00', 'Angina follow-up'),
(32, 32, '2025-02-12', '09:45:00', 'Facial acne'),
(33, 33, '2025-02-13', '10:15:00', 'Tingling & weakness'),
(34, 34, '2025-02-14', '10:45:00', 'Joint swelling'),
(35, 35, '2025-02-15', '11:15:00', 'Sore throat'),
(36, 36, '2025-02-16', '11:45:00', 'Fever and headache'),
(37, 37, '2025-02-17', '12:15:00', 'Mental health'),
(38, 38, '2025-02-18', '12:45:00', 'Pregnancy care'),
(39, 39, '2025-02-19', '01:15:00', 'Kidney function test'),
(40, 40, '2025-02-20', '01:45:00', 'BP check-up'),

(41, 41, '2025-02-21', '09:00:00', 'Cardiac scan'),
(42, 42, '2025-02-22', '09:30:00', 'Itchy skin'),
(43, 43, '2025-02-23', '10:00:00', 'Stroke rehab'),
(44, 44, '2025-02-24', '10:30:00', 'Muscle injury'),
(45, 45, '2025-02-25', '11:00:00', 'Hearing loss'),
(46, 46, '2025-02-26', '11:30:00', 'Cold & sore throat'),
(47, 47, '2025-02-27', '12:00:00', 'Depression therapy'),
(48, 48, '2025-02-28', '12:30:00', 'Infertility review'),
(49, 49, '2025-03-01', '01:00:00', 'Prostate screening'),
(50, 50, '2025-03-02', '01:30:00', 'Cardiac clearance');

--Prescription data:


INSERT INTO prescriptions (appointment_id, medicine_name, dosage, duration, notes)
VALUES
(1, 'Aspirin', '75mg', '5 days', 'Take after meals'),
(2, 'Cetirizine', '10mg', '7 days', 'Once daily at night'),
(3, 'Paracetamol', '500mg', '3 days', 'Only if fever persists'),
(4, 'Ibuprofen', '200mg', '5 days', 'After meals'),
(5, 'Amoxicillin', '500mg', '7 days', 'Complete full course'),
(6, 'Polio Vaccine', '0.5ml', 'One time', 'Oral drops'),
(7, 'Panadol', '500mg', '3 days', 'Twice a day'),
(8, 'Fluoxetine', '20mg', '14 days', 'Take in morning'),
(9, 'Folic Acid', '5mg', '30 days', 'Once daily'),
(10, 'Ciprofloxacin', '250mg', '5 days', 'Before meals'),

(11, 'Atorvastatin', '10mg', '30 days', 'Night only'),
(12, 'Hydrocortisone', '1%', '5 days', 'Apply topically'),
(13, 'Topiramate', '25mg', '10 days', 'Before sleeping'),
(14, 'Calcium D3', '500mg', '30 days', 'With milk'),
(15, 'Azithromycin', '500mg', '3 days', 'Once a day'),
(16, 'Ibuprofen', '400mg', '5 days', 'For fever'),
(17, 'Sertraline', '50mg', '14 days', 'Morning dose'),
(18, 'Iron tablets', '65mg', '30 days', 'After breakfast'),
(19, 'Tamsulosin', '0.4mg', '10 days', 'Night only'),
(20, 'Losartan', '50mg', '30 days', 'Monitor BP'),

(21, 'Nitroglycerin', '0.6mg', '10 days', 'Sublingual'),
(22, 'Clotrimazole', '1%', '7 days', 'Apply locally'),
(23, 'Gabapentin', '300mg', '15 days', 'Twice daily'),
(24, 'Diclofenac', '75mg', '5 days', 'Muscle pain'),
(25, 'Xylometazoline', '0.1%', '3 days', 'Nasal drops'),
(26, 'Hepatitis Vaccine', '1ml', 'One time', 'IM Injection'),
(27, 'Antinal', '200mg', '5 days', 'After food'),
(28, 'Diazepam', '5mg', '7 days', 'Sleep aid'),
(29, 'Duphaston', '10mg', '14 days', 'Pregnancy support'),
(30, 'Augmentin', '625mg', '7 days', 'Post urine test'),

(31, 'Propranolol', '10mg', '10 days', 'Heart rate control'),
(32, 'Benzoyl Peroxide', '2.5%', '5 days', 'Topical use'),
(33, 'Phenytoin', '100mg', '15 days', 'Seizure control'),
(34, 'Calpol', '500mg', '3 days', 'Mild fever'),
(35, 'Cefixime', '200mg', '5 days', 'Twice daily'),
(36, 'ORS sachets', '-', '3 days', 'Rehydration'),
(37, 'Alprazolam', '0.25mg', '5 days', 'Night only'),
(38, 'Prenatal vitamins', 'standard', '30 days', 'One daily'),
(39, 'Vitamin D3', '60000 IU', 'One weekly', 'Check calcium levels'),
(40, 'Amlodipine', '5mg', '30 days', 'BP control'),

(41, 'Metoprolol', '50mg', '15 days', 'Heart rate'),
(42, 'Betamethasone', '0.1%', '3 days', 'Skin allergy'),
(43, 'Levetiracetam', '500mg', '20 days', 'Epilepsy'),
(44, 'Naproxen', '250mg', '5 days', 'Muscle swelling'),
(45, 'Moxifloxacin', '0.5%', '7 days', 'Ear drops'),
(46, 'Paracetamol', '500mg', '3 days', 'Fever relief'),
(47, 'Escitalopram', '10mg', '14 days', 'Morning dose'),
(48, 'Clomid', '50mg', '5 days', 'Start cycle day 2'),
(49, 'Tadalafil', '5mg', '10 days', 'Once daily'),
(50, 'Aspirin', '75mg', '30 days', 'Post cardiac care');

--Billing data: 

INSERT INTO billing (patient_id, room_charges, doctor_fee, medicine_cost, billing_date)
VALUES
(1, 5000.00, 3000.00, 1500.00, '2025-05-01'),
(2, 8000.00, 4500.00, 2300.00, '2025-05-03'),
(3, 3000.00, 2000.00, 1200.00, '2025-05-05'),
(4, 12000.00, 6000.00, 3500.00, '2025-05-06'),
(5, 4500.00, 2500.00, 1100.00, '2025-05-07'),
(6, 7000.00, 4000.00, 2100.00, '2025-05-10'),
(7, 3200.00, 1800.00, 900.00, '2025-05-11'),
(8, 10000.00, 5500.00, 2700.00, '2025-05-13'),
(9, 4000.00, 2200.00, 1300.00, '2025-05-15'),
(10, 6000.00, 3500.00, 1700.00, '2025-05-16'),

(11, 5200.00, 3100.00, 1600.00, '2025-05-18'),
(12, 8100.00, 4600.00, 2500.00, '2025-05-19'),
(13, 3100.00, 2100.00, 1150.00, '2025-05-21'),
(14, 12500.00, 6200.00, 3600.00, '2025-05-22'),
(15, 4600.00, 2550.00, 1050.00, '2025-05-24'),
(16, 6800.00, 3900.00, 2200.00, '2025-05-25'),
(17, 3300.00, 1700.00, 950.00, '2025-05-27'),
(18, 9900.00, 5400.00, 2800.00, '2025-05-28'),
(19, 4100.00, 2250.00, 1400.00, '2025-05-30'),
(20, 6100.00, 3450.00, 1650.00, '2025-05-31'),

(21, 4800.00, 2900.00, 1450.00, '2025-06-01'),
(22, 7500.00, 4200.00, 2400.00, '2025-06-02'),
(23, 2900.00, 1900.00, 1000.00, '2025-06-03'),
(24, 11300.00, 5900.00, 3400.00, '2025-06-04'),
(25, 4300.00, 2600.00, 1200.00, '2025-06-05'),
(26, 6700.00, 3800.00, 2000.00, '2025-06-06'),
(27, 3500.00, 1600.00, 1100.00, '2025-06-07'),
(28, 9400.00, 5100.00, 2600.00, '2025-06-08'),
(29, 4200.00, 2300.00, 1350.00, '2025-06-09'),
(30, 5900.00, 3300.00, 1550.00, '2025-06-10'),

(31, 5300.00, 3000.00, 1450.00, '2025-06-11'),
(32, 7600.00, 4400.00, 2500.00, '2025-06-12'),
(33, 3000.00, 1950.00, 1100.00, '2025-06-13'),
(34, 11700.00, 6000.00, 3700.00, '2025-06-14'),
(35, 4500.00, 2700.00, 1300.00, '2025-06-15'),
(36, 6900.00, 4000.00, 2100.00, '2025-06-16'),
(37, 3600.00, 1700.00, 1050.00, '2025-06-17'),
(38, 9500.00, 5200.00, 2700.00, '2025-06-18'),
(39, 4300.00, 2350.00, 1250.00, '2025-06-19'),
(40, 6200.00, 3400.00, 1600.00, '2025-06-20'),

(41, 5000.00, 3100.00, 1500.00, '2025-06-21'),
(42, 7900.00, 4500.00, 2400.00, '2025-06-22'),
(43, 3200.00, 2000.00, 1150.00, '2025-06-23'),
(44, 11900.00, 6100.00, 3600.00, '2025-06-24'),
(45, 4700.00, 2800.00, 1350.00, '2025-06-25'),
(46, 7000.00, 4100.00, 2200.00, '2025-06-26'),
(47, 3700.00, 1750.00, 1100.00, '2025-06-27'),
(48, 9600.00, 5300.00, 2750.00, '2025-06-28'),
(49, 4400.00, 2400.00, 1400.00, '2025-06-29'),
(50, 6300.00, 3500.00, 1700.00, '2025-06-30');


-- Step 3: Triggers

CREATE TRIGGER trg_room_occupied
ON room_allocations
AFTER INSERT
AS
BEGIN
    UPDATE rooms
    SET is_occupied = 1
    WHERE room_id IN (SELECT room_id FROM inserted);
END;

CREATE TRIGGER trg_room_available
ON room_allocations
AFTER UPDATE
AS
BEGIN
    UPDATE rooms
    SET is_occupied = 0
    WHERE room_id IN (
        SELECT room_id FROM inserted
        WHERE release_date IS NOT NULL
    );
END;

-- Step 4: Stored Procedures

CREATE PROCEDURE AdmitPatient
    @patient_id INT,
    @room_id INT,
    @allocation_date DATE
AS
BEGIN
    INSERT INTO room_allocations (patient_id, room_id, allocation_date)
    VALUES (@patient_id, @room_id, @allocation_date);

    UPDATE rooms SET is_occupied = 1 WHERE room_id = @room_id;
END;

CREATE PROCEDURE DischargePatient
    @allocation_id INT,
    @release_date DATE
AS
BEGIN
    UPDATE room_allocations
    SET release_date = @release_date
    WHERE allocation_id = @allocation_id;

    DECLARE @room_id INT;
    SELECT @room_id = room_id FROM room_allocations WHERE allocation_id = @allocation_id;

    UPDATE rooms SET is_occupied = 0 WHERE room_id = @room_id;
END;

CREATE PROCEDURE GetBillingSummary
    @patient_id INT
AS
BEGIN
    SELECT * FROM billing WHERE patient_id = @patient_id;
END;

-- Step 5: Transaction Example

BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, reason)
    VALUES (1, 1, '2025-06-05', '10:00:00', 'Routine Checkup');

    DECLARE @appointment_id INT = SCOPE_IDENTITY();

    INSERT INTO prescriptions (appointment_id, medicine_name, dosage, duration, notes)
    VALUES (@appointment_id, 'Paracetamol', '500mg', '3 days', 'Take with water');

    COMMIT;
END TRY
BEGIN CATCH
    ROLLBACK;
    PRINT 'Error occurred during appointment and prescription entry.';
END CATCH;

-- Step 6: Views

CREATE VIEW vw_current_allocations AS
SELECT 
    ra.allocation_id,
    p.name AS patient_name,
    r.room_number,
    ra.allocation_date,
    ra.release_date
FROM room_allocations ra
JOIN patients p ON ra.patient_id = p.patient_id
JOIN rooms r ON ra.room_id = r.room_id
WHERE ra.release_date IS NULL;

CREATE VIEW vw_billing_summary AS
SELECT 
    b.bill_id,
    p.name AS patient_name,
    b.room_charges,
    b.doctor_fee,
    b.medicine_cost,
    b.total_amount,
    b.billing_date
FROM billing b
JOIN patients p ON b.patient_id = p.patient_id;


select *from appointments
select *from billing
select *from doctors
select *from patients
select *from prescriptions
select *from room_allocations
select *from rooms