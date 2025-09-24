# Question 1: Clinic Booking System #
   ### 01. Create DataBase Statement ###

CREATE DATABASE clinicdb;

-------------------------------------------------------------------------------------

   ### 02. Create Table Statements ###

CREATE TABLE gender(
id INT PRIMARY KEY,
gender_name VARCHAR (10)
);


CREATE TABLE patient (
id INT PRIMARY KEY,
first_name VARCHAR(10) NOT NULL,
last_name VARCHAR(10) NOT NULL,
gender_id INT,
date_of_birth DATE,
phone_number VARCHAR(15) NOT NULL,
email_address VARCHAR(20) UNIQUE,
area VARCHAR(15),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (gender_id) REFERENCES gender(id)
);



CREATE TABLE doctor (
id INT PRIMARY KEY,
first_name VARCHAR(10) NOT NULL,
last_name VARCHAR(10) NOT NULL,
gender_id INT
);



CREATE TABLE appointment_status(
id INT PRIMARY KEY,
status_name VARCHAR(12) NOT NULL
);



CREATE TABLE appointment (
id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT,
doctor_id INT,
appointment_datetime TIMESTAMP,
status_id INT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (patient_id) REFERENCES patient(id),
FOREIGN KEY (doctor_id) REFERENCES doctor(id),
FOREIGN KEY (status_id) REFERENCES appointment_status(id)
);



CREATE TABLE specialization(
id INT PRIMARY KEY,
specialization_name VARCHAR(25) NOT null
);




CREATE TABLE doctor_specialization(
doctor_id INT,
specialization_id INT,
FOREIGN KEY (doctor_id) REFERENCES doctor(id),
FOREIGN KEY (specialization_id) REFERENCES specialization(id)
);



CREATE TABLE prescription(
id INT PRIMARY KEY,
appointment_id INT,
medicine_name VARCHAR(30),
dosage VARCHAR(10),
instructions text,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
created_by INT,
FOREIGN KEY (created_by) REFERENCES doctor(id),
FOREIGN KEY (appointment_id) REFERENCES appointment(id)
);



CREATE TABLE bill_status(
id INT PRIMARY KEY,
bill_status_name VARCHAR(10) NOT NULL
);



CREATE TABLE payment_method(
id INT PRIMARY KEY,
method_name VARCHAR(20) NOT NULL
);



CREATE TABLE patient_bill(
id INT PRIMARY KEY,
appointment_id INT UNIQUE,
amount DECIMAL,
bill_status_id INT NOT NULL,
payment_method_id INT NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
bill_paid_datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (appointment_id) REFERENCES appointment(id),
FOREIGN KEY (bill_status_id) REFERENCES bill_status(id),
FOREIGN KEY (payment_method_id) REFERENCES payment_method(id)
);


-------------------------------------------------------------------------------------------------------------

    ### 3. Relationship Constraints ###

** Many to many Relationship **
- doctor table and specialization table has many to many relation as Doctor can have more than one specialization and several specializations can be held by multiple doctors.


** One to many relation **
- appointment table and patient table has one to many relation as an appointment will be created to a single patient, but a patient could have multiple appointments with different doctors. 