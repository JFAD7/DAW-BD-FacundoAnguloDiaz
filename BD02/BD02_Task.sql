SELECT VERSION();
/*EXERCISE 1*/
/* Create the gym database */
CREATE DATABASE gym;
/* Select the gym database */
USE gym;

/* Create the client tablet */
CREATE TABLE client ( 
client_id INT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
registration_date DATE NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(50) NOT NULL
);

/* Create the equipment table*/
CREATE TABLE equipment (
equipment_id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
brand VARCHAR(50) NOT NULL,
category ENUM ('Free Weight', 'Cardio', 'Strength') NOT NULL,
availabity BOOLEAN NOT NULL DEFAULT TRUE,
quantity INT NOT NULL CHECK (quantity > 0)
);

/* Create the rent table */
CREATE TABLE RENT(
rent_id INT PRIMARY KEY,
client_id INT NOT NULL,
equipment_id INT NOT NULL,
start_date DATETIME NOT NULL,
end_date DATETIME,
FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)
);

/* Display all tables */
SHOW TABLES;

/* Check the tables */
DESCRIBE CLIENT;
DESCRIBE EQUIPMENT;
DESCRIBE RENT;

/*EXERCISE 2*/

/* Add the tier column*/
ALTER TABLE EQUIPMENT
ADD tier ENUM('Free','Normal','Premium') NOT NULL;

/* Mody the quantity constraint */
ALTER TABLE EQUIPMENT 
ADD CONSTRAINT  chk_quantity_min
CHECK(quantity >= 3);

/* Add a registration date constraint */
ALTER TABLE CLIENT
ADD CONSTRAINT chk_registration_date
CHECK (registraton_date > '2025-03-13');

/* Add a rental start time constraint*/
ALTER TABLE RENT
ADD CONSTRAINT chk_start_time
CHECK( 
TIME(start_date) BETWEEN '6:00' AND '21:00'
);

/* Remove the equipment constraint*/
ALTER TABLE EQUIPMENT
DROP CHECK equipment_chk_1;

/* Remove the phone column */
ALTER TABLE CLIENT
DROP COLUMN phone;

/* Equipment names are unique */
ALTER TABLE EQUIPMENT
ADD CONSTRAINT unique_equipment_name
UNIQUE (name);

/* Change the rent primary key */
ALTER TABLE RENT
DROP PRIMARY KEY;
ALTER TABLE RENT
ADD PRIMARY KEY (rent_id, client_id, equipment_id);

/* Allow only one active rental per client */
CREATE UNIQUE INDEX unique_active_rental
ON RENT((CASE
       WHEN end_date IS NULL THEN client_id
       ELSE NULL
	END));

/* Rename client table to member */
RENAME TABLE CLIENT TO MEMBER;

/* Remove the rent table */
DROP TABLE RENT;

/* Create a user with my name and a password */
CREATE USER 'facundo'@'localhost'
IDENTIFIED BY 'Gym2026'

/* Grant select and insert permission on equipment */
GRANT SELECT, INSERT 
ON gym.EQUIPMENT
TO 'facundo'@'localhost';

SHOW GRANTS FOR 'facundo'@'localhost';
































