CREATE DATABASE healthcare_system;
USE healthcare_system;

-- 1. Patients (PK)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200)
);

-- 2. Doctors (PK)
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100)
);

-- 3. Specializations (Lookup Table)
CREATE TABLE Specializations (
    specialization_id INT PRIMARY KEY AUTO_INCREMENT,
    specialization_name VARCHAR(100)
);

-- 4. Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

-- 5. Doctor_Specialization (FK → Doctors, Specializations)
CREATE TABLE Doctor_Specialization (
    id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_id INT,
    specialization_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (specialization_id) REFERENCES Specializations(specialization_id)
);

-- 6. Appointments (MAIN TABLE 30 ROWS)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    department_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(50),
    fee DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 7. Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    payment_date DATE,
    payment_mode VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- 8. Medicines
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_name VARCHAR(100),
    price DECIMAL(10,2)
);

-- 9. Prescriptions
CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    medicine_id INT,
    dosage VARCHAR(50),
    days INT,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id)
);

-- 10. Reviews
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    rating INT,
    comments VARCHAR(200),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

/*---------insertion----------*/
/*Patients (10 rows)*/
INSERT INTO Patients (patient_id, full_name, gender, age, phone, email, address) VALUES
(1,'Aman Kumar','Male',32,'9876543210','aman.k@example.com','Delhi'),
(2,'Priya Sharma','Female',28,'9876543211','priya.s@example.com','Mumbai'),
(3,'Ravi Singh','Male',45,'9876543212','ravi.s@example.com','Chennai'),
(4,'Geeta Patel','Female',36,'9876543213','geeta.p@example.com','Bangalore'),
(5,'Ramesh Rao','Male',50,'9876543214','ramesh.r@example.com','Hyderabad'),
(6,'Divya Mehta','Female',21,'9876543215','divya.m@example.com','Pune'),
(7,'Suresh Das','Male',40,'9876543216','suresh.d@example.com','Kolkata'),
(8,'Anita Kapoor','Female',29,'9876543217','anita.k@example.com','Ahmedabad'),
(9,'Vijay Kumar','Male',60,'9876543218','vijay.k@example.com','Jaipur'),
(10,'Sneha Reddy','Female',27,'9876543219','sneha.r@example.com','Vizag');
/*Doctors (10 rows)*/
INSERT INTO Doctors (doctor_id, doctor_name, specialization, phone, email) VALUES
(1,'Dr. Rohit','Cardiology','9988776655','rohit@example.com'),
(2,'Dr. Neha','Dermatology','9988776656','neha@example.com'),
(3,'Dr. Akash','Neurology','9988776657','akash@example.com'),
(4,'Dr. Sunita','Pediatrics','9988776658','sunita@example.com'),
(5,'Dr. Raj','Orthopedics','9988776659','raj@example.com'),
(6,'Dr. Alok','ENT','9988776660','alok@example.com'),
(7,'Dr. Simran','Cardiology','9988776661','simran@example.com'),
(8,'Dr. Mohan','Dermatology','9988776662','mohan@example.com'),
(9,'Dr. Karan','Dentistry','9988776663','karan@example.com'),
(10,'Dr. Anita','Gynecology','9988776664','anita@example.com');

/*Specializations (10 rows) */
INSERT INTO Specializations (specialization_id, specialization_name) VALUES
(1,'Cardiology'),
(2,'Dermatology'),
(3,'Neurology'),
(4,'Pediatrics'),
(5,'Orthopedics'),
(6,'ENT'),
(7,'Dentistry'),
(8,'Gynecology'),
(9,'General Medicine'),
(10,'Emergency Medicine');

/*Departments (10 rows) */
INSERT INTO Departments (department_id, department_name) VALUES
(1,'Cardiology'),
(2,'Dermatology'),
(3,'Neurology'),
(4,'Pediatrics'),
(5,'Orthopedics'),
(6,'ENT'),
(7,'Dental'),
(8,'Gynecology'),
(9,'General'),
(10,'Emergency');

/*Doctor_Specialization (10 rows) — connects doctors ↔ specializations */
INSERT INTO Doctor_Specialization (id, doctor_id, specialization_id) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,6,6),
(7,7,1),
(8,8,2),
(9,9,7),
(10,10,8);

/*Appointments — MAIN TABLE (30 rows)

(Fields: appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_time, status, fee) */
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_time, status, fee) VALUES
(1,1,1,1,'2025-01-01','10:00:00','Completed',500.00),
(2,2,2,2,'2025-01-01','11:00:00','Completed',800.00),
(3,3,3,3,'2025-01-02','12:00:00','Pending',1200.00),
(4,4,4,4,'2025-01-02','13:00:00','Completed',400.00),
(5,5,5,5,'2025-01-03','14:30:00','Pending',700.00),
(6,6,6,6,'2025-01-03','15:30:00','Completed',650.00),
(7,7,7,1,'2025-01-04','16:30:00','Completed',500.00),
(8,8,8,2,'2025-01-04','17:30:00','Pending',850.00),
(9,9,9,7,'2025-01-05','10:30:00','Completed',300.00),
(10,10,10,8,'2025-01-05','11:30:00','Completed',900.00),
(11,1,3,3,'2025-01-06','09:30:00','Pending',1200.00),
(12,2,1,1,'2025-01-06','10:30:00','Completed',500.00),
(13,3,2,2,'2025-01-07','11:30:00','Completed',800.00),
(14,4,7,1,'2025-01-07','12:30:00','Pending',500.00),
(15,5,8,2,'2025-01-08','13:30:00','Completed',850.00),
(16,6,5,5,'2025-01-09','14:30:00','Pending',700.00),
(17,7,4,4,'2025-01-09','15:30:00','Completed',400.00),
(18,8,6,6,'2025-01-10','16:30:00','Pending',650.00),
(19,9,9,7,'2025-01-10','17:30:00','Completed',300.00),
(20,10,10,8,'2025-01-11','18:30:00','Pending',900.00),
(21,1,7,1,'2025-01-11','19:00:00','Completed',500.00),
(22,2,4,4,'2025-01-12','08:00:00','Pending',400.00),
(23,3,6,6,'2025-01-12','09:00:00','Completed',650.00),
(24,4,9,7,'2025-01-13','10:00:00','Pending',300.00),
(25,5,10,8,'2025-01-13','11:00:00','Completed',900.00),
(26,6,2,2,'2025-01-14','12:00:00','Pending',800.00),
(27,7,1,1,'2025-01-14','13:00:00','Completed',500.00),
(28,8,3,3,'2025-01-15','14:00:00','Pending',1200.00),
(29,9,8,2,'2025-01-15','15:00:00','Completed',850.00),
(30,10,5,5,'2025-01-16','16:00:00','Pending',700.00);


/* Payments (10 rows) — link to appointments */
INSERT INTO Payments (payment_id, appointment_id, payment_date, payment_mode, amount) VALUES
(1,1,'2025-01-01','UPI',500.00),
(2,2,'2025-01-01','Cash',800.00),
(3,4,'2025-01-02','Card',400.00),
(4,6,'2025-01-03','Card',650.00),
(5,7,'2025-01-04','UPI',500.00),
(6,9,'2025-01-05','Cash',300.00),
(7,10,'2025-01-05','Card',900.00),
(8,12,'2025-01-06','UPI',500.00),
(9,13,'2025-01-07','Card',800.00),
(10,25,'2025-01-13','Cash',900.00);

/*Medicines (10 rows)*/
INSERT INTO Medicines (medicine_id, medicine_name, price) VALUES
(1,'Paracetamol',20.00),
(2,'Amoxicillin',50.00),
(3,'Cetirizine',10.00),
(4,'Azithromycin',60.00),
(5,'Dolo650',30.00),
(6,'Zincovit',40.00),
(7,'Allegra',35.00),
(8,'Benadryl',25.00),
(9,'Aspirin',45.00),
(10,'Multivit',55.00);

/*Prescriptions (10 rows) — link to appointments + medicines*/
INSERT INTO Prescriptions (prescription_id, appointment_id, medicine_id, dosage, days) VALUES
(1,1,1,'1 tablet after food',3),
(2,2,2,'1 tablet twice daily',5),
(3,3,3,'1 tablet at night',7),
(4,4,4,'1 tablet morning',5),
(5,5,5,'1 tablet twice',3),
(6,6,6,'1 tablet daily',10),
(7,7,7,'1 tablet after food',5),
(8,8,8,'1 tablet at night',7),
(9,9,9,'1 tablet morning',3),
(10,10,10,'1 tablet daily',30);

/*Reviews (10 rows)*/
INSERT INTO Reviews (review_id, appointment_id, rating, comments) VALUES
(1,1,5,'Very good consultation'),
(2,2,4,'Helpful doctor'),
(3,4,3,'Average experience'),
(4,6,5,'Excellent service'),
(5,7,4,'Good care'),
(6,9,5,'Punctual and kind'),
(7,10,4,'Satisfied'),
(8,13,3,'Long waiting time'),
(9,15,5,'Great pediatrician'),
(10,25,4,'Overall OK');

/*show tables used select*/
select * from patients;
select * from doctors;
select * from specializations;
select * from departments;
select * from doctor_specialization;
select * from appointments;
select * from payments;
select * from medicines;
select * from prescriptions;
select * from reviews;

/*---------------A — 10 Beginner SELECT / Aggregates----*/
/* 1. Q: Show all patients.*/
select * from patients;
/* 2. Q: Show all doctors and their specialization.*/
select doctor_name, specialization from doctors;
/*3.Q: Count total appointments.*/
select count(*) as total_appointments from appointments;
/*4.Q: List appointments with status 'Pending'.*/
select * from appointments where status='pending';
/*5.Q: Show average fee for appointments.*/
select avg(fee) as avg_fees from appointments;
/*6.Q: Show patients older than 40.*/
select * from patients where age > 40;
/*7.Q: List distinct departments used in appointments.*/
select distinct d.department_name
from departments as  d 
inner join appointments as a on d.department_id = a.department_id;

/*8.Q: Total payments collected.*/
select sum(amount) as total_payment from payments;
/*9.Find min and max appointment fee.*/
select min(fee) as minimum_fees , max(fee) as maximum_fees from appointments;
/*10.Q: Count patients by gender.*/
select gender, count(*) from patients
group by gender;

/*beginer to intermediate using function*/

/*1️. Find the total appointments booked per day*/
select appointment_date,count(*) as total_appointment
from appointments
group by appointment_date
order by appointment_date;
/*2.Get upcoming appointments within next 7 days*/ -- some doubt
select * from appointments;
select appointment_id, patient_id,doctor_id,appointment_date
from appointments
where appointment_date between curdate() and date_add(curdate(), interval 7 day);
/*3.Extract month name from appointment date*/
select appointment_date, monthname(appointment_date) as monthname
from appointments;

/*4.Show patient names in uppercase*/
select * from patients;
select full_name,upper(full_name)as patientnameupper from patients;
/*5.Find patients whose name contains ‘an’*/
select patient_id, full_name from patients where full_name like '%an%';
/*6.Calculate total revenue collected from payments*/
select * from payments;
select sum(amount) as total_revenue from payments;
/*7.Find the highest fee appointment*/
select * from appointments;
select appointment_id,patient_id,fee
from appointments 
order by fee desc
limit 1;
select  max(fee) as high_fee  from appointments limit 1;
/*Show average appointment fee by department*/
select department_id, avg(fee) as avg_fee
from appointments
group by department_id
order by avg_fee desc;
/*9.Find duplicate doctor specializations*/
select * from doctors;
select distinct specialization from doctors;
/*but i have only duplicate*/
select specialization, count(*) as total
from doctors
group by specialization
having count(*)>1;
commit;
/*----------joins----------*/
/*1. Inner Join — patient + appointment (show patient name & date)*/
select p.full_name,a.appointment_date from patients p
inner join appointments a on p.patient_id = a.patient_id;
/*2.Inner Join — appointment + doctor*/
SELECT a.appointment_id, p.full_name, d.doctor_name 
FROM Appointments a 
JOIN Patients p ON a.patient_id=p.patient_id
JOIN Doctors d ON a.doctor_id=d.doctor_id;
/*3.LEFT JOIN — show all appointments and any payment (if exists)*/
select a.appointment_id,a.appointment_date,p.amount
from appointments a 
left join payments p on a.appointment_id = p.appointment_id;
/*4.LEFT JOIN — patients and their appointments (include patients without appointments) */
select pa.full_name,a.appointment_date from patients
pa left join appointments a on pa.patient_id = a.patient_id;
/*5.RIGHT JOIN — show payments and appointment details*/
select p.payment_id,p.amount,a.appointment_date from payments p
right join appointments a on p.appointment_id=a.appointment_id;
/*6.INNER JOIN across three tables (appointment, doctor, department)*/
select a.appointment_id,d.doctor_name,dept.department_name 
from appointments a
join doctors d on a.doctor_id = d.doctor_id
 join departments dept 
 on a.department_id = dept.department_id;
 /*7.Find prescriptions with patient name & medicine*/
 select pr.prescription_id, pa.full_name, m.medicine_name 
 from prescriptions pr 
 join appointments a on pr.appointment_id=a.appointment_id
 join patients pa on a.patient_id = pa.patient_id 
 join medicines m on pr.medicine_id=m.medicine_id;
 /*8.Doctors who have specializations (list doctor & specialization)*/
 select d.doctor_name, s.specialization_name 
 from doctor_specialization ds
 join doctors d on ds.doctor_id = d.doctor_id 
 join specializations s on ds.specialization_id =s.specialization_id;
/*9.Find appointments without payments (LEFT and filter NULL)*/
select a.appointment_id from appointments a 
left join payments p on a.appointment_id = p.appointment_id 
where p.payment_id is null;
/*10.Show doctors and number of appointments (JOIN + GROUP BY)*/
select d.doctor_name,count(a.appointment_id) as appointment_count from doctors d
left join appointments a on d.doctor_id = a.doctor_id group by d.doctor_id;
/*subquery*/
/*Find patients who have appointments with doctor_id = 1.*/
SELECT * FROM Patients WHERE patient_id IN (SELECT patient_id FROM Appointments WHERE doctor_id=1);
 /*Find appointments whose fee is greater than the average fee.*/
 SELECT * FROM Appointments WHERE fee > (SELECT AVG(fee) FROM Appointments);
 /*Find doctors who have at least one appointment (use EXISTS).*/
 SELECT * FROM Doctors d WHERE EXISTS (SELECT 1 FROM Appointments a WHERE a.doctor_id=d.doctor_id);
 /*Get patients who paid more than 700 in any payment.*/
 SELECT DISTINCT p.* FROM Patients p WHERE p.patient_id IN 
 (SELECT a.patient_id FROM Appointments a JOIN Payments pay
 ON a.appointment_id = pay.appointment_id WHERE pay.amount > 700);
 /*Find the appointment(s) with the maximum fee.*/
 SELECT * FROM Appointments WHERE fee = (SELECT MAX(fee) FROM Appointments);
 /*1.Use CTE to list doctors and their appointment counts, ordered desc.
*/
WITH doc_counts AS (
  SELECT doctor_id, COUNT(*) AS cnt FROM Appointments GROUP BY doctor_id
)
SELECT d.doctor_name, dc.cnt
FROM doc_counts dc JOIN Doctors d ON dc.doctor_id = d.doctor_id
ORDER BY dc.cnt DESC;



SELECT doc.doctor_name, COALESCE(pd.revenue,0) AS revenue FROM Doctors doc LEFT JOIN pay_doc pd ON doc.doctor_id = pd.doctor_id ORDER BY revenue DESC;
/*-------window function--------*/
/*Row number of appointments per doctor (partition by doctor)*/
SELECT appointment_id, doctor_id, ROW_NUMBER() OVER (PARTITION BY doctor_id ORDER BY appointment_date, appointment_time) AS rn FROM Appointments;
/*Rank doctors by total appointments (descending)*/
SELECT doctor_id, RANK() OVER (ORDER BY COUNT(*) DESC) FROM Appointments GROUP BY doctor_id;
/*Running total (cumulative sum) of fees ordered by date*/
SELECT appointment_id, appointment_date, fee, SUM(fee) OVER (ORDER BY appointment_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total FROM Appointments;
/*Moving average of last 3 fees (for each date order)*/
SELECT appointment_id, fee, AVG(fee) OVER (ORDER BY appointment_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg FROM Appointments;
/*Partitioned average fee by department*/
SELECT appointment_id, department_id, fee, AVG(fee) OVER (PARTITION BY department_id) AS avg_dept_fee FROM Appointments;
/* Percent rank of fee across all appointments*/
SELECT appointment_id, fee, PERCENT_RANK() OVER (ORDER BY fee) AS pct_rank FROM Appointments;
/*Difference between fee and department average using window*/
SELECT appointment_id, fee, fee - AVG(fee) OVER (PARTITION BY department_id) AS diff_from_dept_avg FROM Appointments;
commit;
/*index*/
CREATE INDEX idx_patient_phone
ON Patients(phone);

SELECT patient_id, full_name, phone
FROM Patients
WHERE phone = '9876543210';

/*index multiple*/
CREATE INDEX idx_doctor_date
ON Appointments(doctor_id, appointment_date);

SELECT appointment_id, status
FROM Appointments
WHERE doctor_id = 5 or appointment_date = CURDATE();
/*Duplicate records sample*/
SELECT doctor_name, COUNT(*)
FROM Doctors
GROUP BY doctor_name
HAVING COUNT(*) > 1;
/*-------trigger*/
CREATE TRIGGER after_payment
AFTER INSERT ON Payments
FOR EACH ROW
INSERT INTO Logs(message)
VALUES ('Payment completed for appointment ' || NEW.appointment_id);

/*--store procedure*/
DELIMITER $$
CREATE PROCEDURE GetDoctorAppointments(IN doc_id INT)
BEGIN
  SELECT * FROM Appointments WHERE doctor_id = doc_id;
END $$
DELIMITER ;

CALL GetDoctorAppointments(3);


commit;




