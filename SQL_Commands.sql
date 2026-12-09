CREATE DATABASE IF NOT EXISTS airline_db;
USE airline_db;

DROP TABLE IF EXISTS airline_routes;

CREATE TABLE airline_routes (
    FlightID            VARCHAR(15)    NOT NULL PRIMARY KEY,
    RouteCode           VARCHAR(10)    NOT NULL,
    Origin              CHAR(3)        NOT NULL,
    Destination         CHAR(3)        NOT NULL,
    FlightDate          DATE           NOT NULL,
    FlightDurationMins  INT            NOT NULL,
    AircraftType        VARCHAR(50),
    SeatsAvailable      INT            NOT NULL,
    SeatsSold           INT            NOT NULL,
    Revenue             DECIMAL(14,2)  NOT NULL,
    OperationalCost     DECIMAL(14,2)  NOT NULL,
    INDEX idx_route (RouteCode),
    INDEX idx_date  (FlightDate)
);


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/AirlineRoutesData.csv'
INTO TABLE airline_routes   
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(FlightID, RouteCode, Origin, Destination, @d, FlightDurationMins,
 AircraftType, SeatsAvailable, SeatsSold, Revenue, OperationalCost)
SET FlightDate = STR_TO_DATE(@d, '%d-%m-%Y');


SELECT COUNT(*) AS total_flights FROM airline_routes;


-- ---------------------------------------------------------------------
-- 1. Top 10 most frequent routes based on number of flights
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    COUNT(*) AS Total_Flights
FROM airline_routes
GROUP BY RouteCode
ORDER BY total_flights DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 2. Average revenue, cost and profit per route
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    COUNT(*)  AS Total_Flights,
    ROUND(AVG(Revenue), 2)  AS Avg_Revenue,
    ROUND(AVG(OperationalCost), 2)   AS Avg_Cost,
    ROUND(AVG(Revenue - OperationalCost), 2)  AS Avg_Profit
FROM airline_routes
GROUP BY RouteCode
ORDER BY avg_profit DESC;


-- ---------------------------------------------------------------------
-- 3. Underperforming routes (average profit is negative)
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    COUNT(*)  AS Total_Flights,
    ROUND(AVG(Revenue), 2)  AS Avg_Revenue,
    ROUND(AVG(OperationalCost), 2)   AS Avg_Cost,
    ROUND(AVG(Revenue - OperationalCost), 2)  AS Avg_Profit
FROM airline_routes
GROUP BY RouteCode
HAVING AVG(Revenue - OperationalCost) < 0
ORDER BY avg_profit ASC;


-- ---------------------------------------------------------------------
-- 4. Seat occupancy (load factor) % for each route
--    Computed as total seats sold / total seats available (weighted),
--    which is more accurate than averaging per-flight percentages.
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    SUM(SeatsSold)                                           AS total_seats_sold,
    SUM(SeatsAvailable)                                      AS total_seats_available,
    ROUND(SUM(SeatsSold) * 100.0 / SUM(SeatsAvailable), 2)   AS seat_occupancy_pct
FROM airline_routes
GROUP BY RouteCode
ORDER BY seat_occupancy_pct DESC;


-- ---------------------------------------------------------------------
-- 5. Monthly trend of profit per route
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    DATE_FORMAT(FlightDate, '%Y-%m')           AS flight_month,
    COUNT(*)                                   AS total_flights,
    ROUND(SUM(Revenue), 2)                     AS total_revenue,
    ROUND(SUM(OperationalCost), 2)             AS total_cost,
    ROUND(SUM(Revenue - OperationalCost), 2)   AS total_profit
FROM airline_routes
GROUP BY RouteCode, DATE_FORMAT(FlightDate, '%Y-%m')
ORDER BY RouteCode, flight_month;


-- ---------------------------------------------------------------------
-- 6. Profitability of domestic vs international routes
--    The dataset has no domestic/international column, so we map each
--    airport (IATA code) to its country and classify a route as
--    DOMESTIC when origin and destination are in the same country.
--    NOTE: all 24 airports in this dataset are Indian, so every route
--    comes out as Domestic. The query still works if you later add
--    foreign airports to the lookup table.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS airport_country;

CREATE TABLE airport_country (
    AirportCode CHAR(3)     PRIMARY KEY,
    Country     VARCHAR(50) NOT NULL
);

INSERT INTO airport_country (AirportCode, Country) VALUES
('AMD','India'), ('BBI','India'), ('BLR','India'), ('BOM','India'),
('CCU','India'), ('CJB','India'), ('COK','India'), ('DEL','India'),
('GAU','India'), ('GOI','India'), ('HYD','India'), ('IDR','India'),
('IXC','India'), ('IXR','India'), ('JAI','India'), ('LKO','India'),
('MAA','India'), ('NAG','India'), ('PAT','India'), ('PNQ','India'),
('SXR','India'), ('TRV','India'), ('VNS','India'), ('VTZ','India');

SELECT
    CASE WHEN o.Country = d.Country THEN 'Domestic' ELSE 'International' END AS route_type,
    COUNT(*)                                                 AS total_flights,
    ROUND(AVG(a.Revenue), 2)                                 AS avg_revenue,
    ROUND(AVG(a.OperationalCost), 2)                         AS avg_cost,
    ROUND(AVG(a.Revenue - a.OperationalCost), 2)             AS avg_profit,
    ROUND(SUM(a.Revenue - a.OperationalCost), 2)             AS total_profit,
    ROUND(SUM(a.Revenue - a.OperationalCost) * 100.0
          / SUM(a.Revenue), 2)                               AS profit_margin_pct
FROM airline_routes a
JOIN airport_country o ON a.Origin      = o.AirportCode
JOIN airport_country d ON a.Destination = d.AirportCode
GROUP BY route_type;


-- ---------------------------------------------------------------------
-- 7. Rank routes by revenue per minute of flight duration
-- ---------------------------------------------------------------------
SELECT
    RouteCode,
    ROUND(SUM(Revenue), 2)   AS total_revenue,
    SUM(FlightDurationMins)    AS total_flight_mins,
    ROUND(SUM(Revenue) / SUM(FlightDurationMins), 2)  AS revenue_per_minute,
    RANK() OVER (ORDER BY SUM(Revenue) / SUM(FlightDurationMins) DESC) AS revenue_rank
FROM airline_routes
GROUP BY RouteCode
ORDER BY revenue_rank;