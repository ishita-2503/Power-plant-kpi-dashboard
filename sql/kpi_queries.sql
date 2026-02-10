CREATE DATABASE power_plant_kpi;
USE power_plant_kpi;

CREATE TABLE power_plant_kpi (
    date DATE,
    unit_id VARCHAR(20),
    capacity_mw INT,
    energy_generated_mwh DOUBLE,
    fuel_consumed_ton DOUBLE,
    downtime_hours INT,
    fuel_cost_per_ton DOUBLE,
    co2_emission_ton DOUBLE,
    plf DOUBLE,
    availability DOUBLE,
    fuel_cost DOUBLE,
    revenue DOUBLE,
    profit DOUBLE
);

DESCRIBE power_plant_kpi;

SELECT COUNT(*) FROM power_plant_kpi;

#total power generation
SELECT SUM(energy_generated_mwh) AS total_generation_mwh
FROM power_plant_kpi;


#average plf
SELECT ROUND(AVG(plf), 3) AS avg_plf
FROM power_plant_kpi;

#unit wise performance
SELECT unit_id,
       ROUND(SUM(energy_generated_mwh), 2) AS total_generation,
       ROUND(AVG(availability), 3) AS avg_availability
FROM power_plant_kpi
GROUP BY unit_id;


#monthly genration trend
SELECT DATE_FORMAT(date, '%Y-%m') AS month,
       ROUND(SUM(energy_generated_mwh), 2) AS monthly_generation
FROM power_plant_kpi
GROUP BY month
ORDER BY month;

#profit by unit
SELECT unit_id,
       ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(SUM(fuel_cost), 2) AS total_fuel_cost,
       ROUND(SUM(profit), 2) AS total_profit
FROM power_plant_kpi
GROUP BY unit_id;




