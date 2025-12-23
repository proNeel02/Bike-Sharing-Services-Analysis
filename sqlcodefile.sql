-- CREATING TABLE FOR EACH SHEET DATA SEPARATELY

CREATE TABLE Final_Weather_Data(
City VARCHAR(50),
Date TIMESTAMP,
Temperature_C FLOAT,
Rainfall_MM  FLOAT,
Wind_Speed_KMH FLOAT,
Humidity_PCT   FLOAT
);

CREATE TABLE Final_Trips_Data(

Trip_ID INT,
User_ID  INT,
Bike_ID INT,
Start_Station_ID INT,
End_Station_ID INT,
Start_Time TIMESTAMP,
End_Time TIMESTAMP,
Trip_Duration_Min INT,
Distance_KM FLOAT,
Ride_Type VARCHAR(10)

);

CREATE TABLE Final_Users_Data(
User_ID INT,
Age INT,
Gender VARCHAR(10),
Subscription_Type VARCHAR(10),
Signup_Date TIMESTAMP,
City VARCHAR(50)
);


CREATE TABLE Final_Stations_Data(

Station_ID INT,
Station_Name VARCHAR(50),
Latitude FLOAT,
Longitude FLOAT,
City  VARCHAR(50),
Bike_Capacity INT,
Total_Bikes_Available INT

);


CREATE TABLE Final_Revenue_Data(

User_ID INT,
Date TIMESTAMP,
Payment_Type VARCHAR(50),
Total_Fare FLOAT,
Fines INT
);


CREATE TABLE Final_Maintenance_Data(
Bike_ID INT,
Maintenance_Date TIMESTAMP,
Issue_Reported VARCHAR(50),
Downtime_Hours INT
);

CREATE TABLE Final_Bikes_Data(

Bike_ID INT,
Bike_Type VARCHAR(50),
Purchase_Date TIMESTAMP,
Last_Maintenance_Date TIMESTAMP
);


-- lets begin with importing data in the above created table
SELECT * FROM final_weather_data;
SELECT * FROM final_users_data;

SELECT * FROM final_trips_data;

SELECT * FROM final_stations_data;


SELECT * FROM final_revenue_data;

SELECT * FROM Final_Maintenance_Data;

SELECT * FROM final_bikes_data;

-- Now we are checking imported data with the sheet data to verify all the records are get in tables or not
SELECT COUNT(bike_id) FROM final_bikes_data; 
-- NOW WE ARE CHECKING FOR ANY NULL VALUES

SELECT 
SUM(CASE WHEN bike_id IS NULL THEN 1 ELSE 0 END) AS nulls_bikeid,
SUM(CASE WHEN bike_type IS NULL THEN 1 ELSE 0 END) AS nulls_bike_types,
SUM(CASE WHEN purchase_date IS NULL THEN 1 ELSE 0 END) AS nulls_purchasedate,
SUM(CASE WHEN last_maintenance_date IS NULL THEN 1 ELSE 0 END) AS nulls_maint_date
FROM final_bikes_data;


SELECT * FROM final_weather_data;

SELECT 
SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS city_null,
SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS date_null,
SUM(CASE WHEN Temperature_C IS NULL THEN 1 ELSE 0 END) AS temp_null,
SUM(CASE WHEN rainfall_mm IS NULL THEN 1 ELSE 0 END) AS rain_null,
SUM(CASE WHEN wind_speed_kmh IS NULL THEN 1 ELSE 0 END) AS wind_null,
SUM(CASE WHEN humidity_pct IS NULL THEN 1 ELSE 0 END) AS humidity_null
FROM final_weather_data;


SELECT * FROM final_users_data;

SELECT COUNT(user_id) FROM final_users_data;

SELECT 
SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_user,
SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
SUM(CASE WHEN subscription_type IS NULL THEN 1 ELSE 0 END) AS null_type,
SUM(CASE WHEN signup_date IS NULL THEN 1 ELSE 0 END) AS null_date,
SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS null_city
FROM final_users_data;


SELECT * FROM final_trips_data;

SELECT COUNT(trip_id) FROM final_trips_data;

SELECT 
SUM(CASE WHEN trip_id IS NULL THEN 1 ELSE 0 END) AS null_trip,
SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_user,
SUM(CASE WHEN bike_id IS NULL THEN 1 ELSE 0 END) AS null_bike_id,
SUM(CASE WHEN start_station_id IS NULL THEN 1 ELSE 0 END) AS null_start_station,
SUM(CASE WHEN end_station_id IS NULL THEN 1 ELSE 0 END) AS null_end_station,
SUM(CASE WHEN start_time IS NULL THEN 1 ELSE 0 END) AS null_stime,
SUM(CASE WHEN end_time IS NULL THEN 1 ELSE 0 END) AS null_etime,
SUM(CASE WHEN trip_duration_min IS NULL THEN 1 ELSE 0 END) AS null_tdm,
SUM(CASE WHEN distance_km IS NULL THEN 1 ELSE 0 END) AS null_dis,
SUM(CASE WHEN ride_type IS NULL THEN 1 ELSE 0 END) AS null_rt
FROM final_trips_data;



SELECT * FROM final_stations_data;

SELECT COUNT(station_id) FROM final_stations_data;

SELECT 
SUM(CASE WHEN station_id IS NULL THEN 1 ELSE 0 END) AS null_sid, 
SUM(CASE WHEN latitude  IS NULL THEN 1 ELSE 0 END) AS null_latitude,
SUM(CASE WHEN longitude IS NULL THEN 1 ELSE 0 END) AS null_longitude,
SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS null_city,
SUM(CASE WHEN bike_capacity IS NULL THEN 1 ELSE 0 END) AS null_bc,
SUM(CASE WHEN  station_name IS NULL THEN 1 ELSE 0 END) AS null_station_name,
SUM(CASE WHEN  total_bikes_available IS NULL THEN 1 ELSE 0 END) AS null_t_b_a
FROM final_stations_data;


SELECT * FROM final_revenue_data LIMIT 5;

select count(user_id) FROM final_revenue_data;

SELECT 
SUM(CASE WHEN  user_id IS NULL THEN 1 ELSE 0 END) AS null_user_id,
SUM(CASE WHEN  date IS NULL THEN 1 ELSE 0 END) AS null_date,
SUM(CASE WHEN payment_type  IS NULL THEN 1 ELSE 0 END) AS null_payment_type,
SUM(CASE WHEN total_fare  IS NULL THEN 1 ELSE 0 END) AS null_user_idtotal_fare,
SUM(CASE WHEN fines  IS NULL THEN 1 ELSE 0 END) AS null_user_idfines
FROM final_revenue_data;


SELECT * FROM Final_Maintenance_Data LIMIT 5;

SELECT COUNT(bike_id) FROM final_Maintenance_data;

SELECT 
SUM(CASE WHEN  bike_id IS NULL THEN 1 ELSE 0 END) AS nullbid,
SUM(CASE WHEN maintenance_date IS NULL THEN 1 ELSE 0 END) AS maintenance_date,
SUM(CASE WHEN issue_reported IS NULL THEN 1 ELSE 0 END) AS issue_reported,
SUM(CASE WHEN downtime_hours IS NULL THEN 1 ELSE 0 END) AS downtime_hours
FROM final_Maintenance_data;
























