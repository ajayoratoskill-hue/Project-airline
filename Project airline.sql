Create database Project;

use project;
drop table airline;

Create table airline (
Passenger_ID varchar(20),
First_Name varchar(50),
Last_Name varchar(50),
Gender varchar(50),
Age int,
Nationality	varchar(50),
Airport_Name varchar(100),
Airport_Country_Code varchar(50),
Country_Name varchar(50),
Airport_Continent varchar(50),
Continents varchar(50),
Departure_Date date,
Arrival_Airport varchar(100),
Pilot_Name varchar(100),
Flight_Status varchar(50)
);

describe airline;
select * from airline;

select count(*) from airline;

-- 1. Retrieve all passenger details for flights that are Delayed.
select passenger_ID, flight_status
from airline
where flight_status = 'Delayed';

-- 2. Display the First Name, Last Name, and Nationality of passengers whose Age is greater than 40.
select First_name, last_name, nationality, age
from airline
where age > 40;

-- 3. Show all passenger records sorted by Age in descending order.
select first_name, age
from airline
order by age DESC;

-- 4. Find the average Age of passengers grouped by Gender.
select gender, avg(age) as Avg_age
from airline
group by gender;

-- 5. Count the total number of passengers for each Airport Continent.
select airport_continent, count(passenger_id) as No_of_passengers
from airline
group by airport_continent;

-- 6. Retrieve a list of distinct Nationalities from the passenger table.
select distinct(nationality)
from airline;

-- 7. Find all passengers whose Departure Date is after '2022-01-01'.
select first_name, departure_date
from airline
where departure_date > '2022-01-01'
order by departure_date desc;

-- 8. Display the Airport Name and total number of passengers, only for airports having more than 5 passengers.
select airport_name, count(*) as No_of_passengers
from airline
group by airport_name
having count(*) > 1;

-- 9. List all passengers whose First Name starts with the letter 'A'.
select first_name 
from airline
where first_name LIKE 'A%'
order by first_name;

-- 10. Retrieve all passengers who are Female, belong to the Europe continent, and whose Flight Status is 'ON' time.
select passenger_id, gender, airport_continent
from airline
where gender = 'Female' AND Flight_status = 'On time' AND continents = 'Europe'
order by passenger_id;

-- 11. Analyze the overall distribution of Flight Status by counting the number of flights under each status 
-- (On Time, Delayed, Cancelled).
select flight_status, count(*) AS Count_of_flight
from airline
group by flight_status;

-- 12. Identify the Airport Name with the highest number of delayed flights.
select airport_name, count(*) AS Delayed_flights
from airline
where flight_status = 'Delayed'
group by airport_name
order by Delayed_flights desc
LIMIT 1;

-- 13. Find the Country Name where flight cancellations occur most frequently.
select country_name, count(flight_status) as Freq_delay
from airline
where flight_status = 'Delayed'
group by country_name
order by freq_delay desc;

-- 14. Determine which Continent has the highest delay rate compared to total flights.
select continents, count(flight_status) as Delay_count
from airline
where flight_status = 'Delayed'
group by continents
order by Delay_count desc
LIMIT 1;

-- 15. Analyze monthly trends by counting flights per Flight Status based on Departure Date.
select DATE_FORMAT(departure_date, '%Y-%m') AS month, flight_status, count(*)
from airline 
group by flight_status, month
order by month;
 
-- 16. Identify the peak departure periods (year or month) with the highest number of delayed flights.
select EXTRACT(month from departure_date) as Period_of_time, count(*) as Delayed_status
from airline
where flight_status = 'Delayed'
group by Period_of_time
order by delayed_status desc
limit 1;

select Date_format(departure_date, '%Y-%m') as Period_of_time, count(*) as Delayed_status
from airline
where flight_status = 'Delayed'
group by period_of_time
order by delayed_status desc
LIMIT 1;

-- 17. Compare the average Age of passengers across different Flight Status categories.
select avg(age) as Avg_age, flight_status
from airline
group by flight_status;

-- 18. Analyze the distribution of Flight Status by Gender.
select gender, flight_status, count(passenger_id) as Pass_count
from airline
group by gender, flight_status
order by Gender;

-- 19. Identify the top 5 Nationalities most affected by delayed or cancelled flights.
select Nationality, count(*)
from airline
where flight_status IN('Delayed', 'Cancelled')
group by Nationality
order by count(*) desc
limit 5;

-- 20. Determine whether certain age groups (e.g., below 30, 30–50, above 50) experience more delays or cancellations.
select flight_status, count(*),
CASE 
when age < 30 then 'Young'
when age between 30 AND 50 then 'Mid age'
else 'Senior'
end as Age_group
from airline
where flight_status IN('Delayed', 'Cancelled')
group by age_group, flight_status
order by age_group, flight_status;

-- 21. For each passenger, calculate the total number of flights they have taken & display it alongside their details.
  select passenger_id, first_name, age, nationality,
  count(*) over(partition by passenger_id)
  from airline
  order by passenger_id;

-- 22. Assign a rank to each flight within its airport based on Departure_Date, with the earliest flight ranked 1.
select airport_name, departure_date,
rank() over (partition by airport_name order by departure_date) as flight_rank
from airline;

select airport_name, flight_status, departure_date, passenger_id,
rank() over(partition by airport_name order by departure_date) as flight_rank
from airline
order by airport_name, flight_rank;

-- 23. Calculate the average age of passengers per airport and display it alongside each passenger’s record.
select airport_name, first_name,
avg(age) over (partition by airport_name order by first_name ) as avg_of_age
from airline;









