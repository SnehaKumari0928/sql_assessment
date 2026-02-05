CREATE DATABASE railway_reservation_system;
USE railway_reservation_system;
CREATE TABLE train(
       train_num INT PRIMARY KEY,
       train_name varchar(100),
       train_type varchar(100),
       source VARCHAR(50),
       destination VARCHAR(50)
       );
       
CREATE TABLE passenger(
       passenger_id INT PRIMARY KEY,
       passenger_name VARCHAR(50),
       age INT,
       gender VARCHAR(50)
       );
       
CREATE TABLE booking(
       booking_id INT PRIMARY KEY,
       passenger_id INT,
	   train_num INT,
       source VARCHAR(50),
       destination VARCHAR(50),
       status VARCHAR(50),
       FOREIGN KEY(passenger_id) REFERENCES passenger(passenger_id),
       FOREIGN KEY(train_num) REFERENCES train(train_num)
       );
       
CREATE TABLE stops(
        stop_id INT PRIMARY KEY,
        train_num INT,
        FOREIGN KEY(train_num) REFERENCES train(train_num)
);
       
INSERT INTO train VALUES
(1,"Satabadi Express","Express","Amritsar","Delhi"),
(2,"Chhatisgarh Express","Express","Jalandhar","Meerut"),
(3,"Agra Cantt","Local","Hoshiarpur","New Delhi"),
(4,"Satabadi","Express","Ludhiana","Delhi");

INSERT INTO passenger VALUES
(101,"Sneha",32,"Female"),
(102,"Neha",42,"Female"),
(103,"Amit",32,"Male"),
(104,"Ankush",43,"Male");

INSERT INTO bookings VALUES
(2601,101,2,"Jalandhar","Delhi"),
(2602,104,4,"Ludhiana","Karnal"),
(2603,104,4,"Jalandhar","Delhi"),
(2604,101,2,"Jalandhar","Delhi");

-- 1.
SELECT p1.passenger_name,t1.train_name,b1.source,b1.destination
FROM 
passenger p1 left  JOIN booking b1 
ON p1.passenger_id = b1.passenger_id left JOIN train t1 ON b1.train_num = t1.train_num;


-- 2.

select t1.train_name, COUNT(*) as num_passenger
from
train t1 JOIN booking b1 
ON t1.train_num = b1.train_num
GROUP BY t1.train_num;

-- 3.
select p1.passenger_name,COUNT(*) as train_booked
from 
passenger p1 
join 
booking b1 ON p1.passengerid = b1.passenger_id
GROUP BY passenger_id;

-- 4. 
select t1.train_num, t1.train_name
from train t1 LEFT JOIN 
booking b1
ON t1.train_num = b1.train_num
GROUP BY t1.train_num HAVING COUNT(*) = 0;

-- 5.
select * from train 
where available = 0;



        