<div align="center">

# ✈️ SkyRoutes: Route Profitability Analysis
### *SQL + Power BI Project — Which Airline Routes Make Money, Which Lose It, and Why*

[![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![MySQL](https://img.shields.io/badge/MySQL-Analysis-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Excel](https://img.shields.io/badge/CSV%20%2F%20Excel-Source_Data-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)](https://www.microsoft.com/en-us/microsoft-365/excel)
[![Records](https://img.shields.io/badge/Records-100%2C000_Flights-7B2FBE?style=for-the-badge)](#-dataset)

<br/>

> *"Every route tells a story — profit shows who is winning, losses show where to look next."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🗂️ Dataset](#️-dataset)
- [🔄 Project Workflow](#-project-workflow)
- [🧮 SQL Analysis](#-sql-analysis)
- [📊 Power BI Dashboard](#-power-bi-dashboard)
- [💡 Key Insights](#-key-insights)
- [✅ Recommendations](#-recommendations)
- [🛠️ Tech Stack](#️-tech-stack)
- [🚀 How to Run](#-how-to-run)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**SkyRoutes: Route Profitability Analysis** evaluates the performance of an airline network using **100,000 flight records** across **552 routes** between **January 2025 and December 2026**. The project has two parts:

1. **SQL analysis (MySQL)** — seven business questions answered with queries on route frequency, profit, losses, load factor, monthly trends, domestic vs international split and revenue per flight minute.
2. **Power BI dashboard** — an interactive report with slicers for **Aircraft Type**, **Flight Month** and **Route Code**, showing top routes, geography, occupancy, monthly profit and cost vs revenue.

A short written findings file (`RouteInsights.txt`) summarises the main takeaways and recommended actions for management.

---

## 🎯 Problem Statement

> **Objective:** Identify which routes and aircraft types drive profit for SkyRoutes, which ones lose money, and whether the differences come from demand (seat occupancy) or from cost and pricing.

| ❓ Business Question | 🔍 Answered By |
|---------------------|----------------|
| Which routes operate most often? | SQL Task 1 |
| What are the average revenue, cost and profit per route? | SQL Task 2 |
| Which routes are underperforming (negative profit)? | SQL Task 3 |
| How full are the aircraft on each route? | SQL Task 4 · Dashboard gauge |
| How does profit change month by month? | SQL Task 5 · Dashboard trend |
| Are domestic or international routes more profitable? | SQL Task 6 |
| Which routes earn the most per minute in the air? | SQL Task 7 |

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🎛️ **Three Slicers** | Filter the whole report by Aircraft Type, Flight Month and Route Code |
| 🏆 **Top 10 Routes by Profit** | Ranked bar chart with profit labels in millions |
| 🗺️ **Origin–Destination Map** | Bubble map showing where network activity is concentrated |
| 🎯 **Occupancy Gauge** | Average seat occupancy (0.78) against a target marker of 0.85 |
| 📉 **Monthly Profit Trend** | Line chart of network profit across the 24 months |
| 📊 **Cost vs Revenue per Route** | Stacked columns comparing revenue and total cost for the leading routes |
| 🧮 **Seven SQL Tasks** | Fully commented, re-runnable MySQL script from table creation to analysis |
| 📝 **Written Insights** | Findings and recommendations summarised in `RouteInsights.txt` |

---

## 🏗️ Project Structure

```
📦 SkyRoutes-Route-Profitability-Analysis/
│
├── 🗂️ Dataset/
│   └── 📄 AirlineRoutesData.csv                        ← Source data (100,000 flights, ~8 MB)
│
├── 📊 SkyRoutes_Routes_Profitability_Analysis.pbix     ← Power BI dashboard
├── 🧮 SQL_Commands.sql                                 ← MySQL script (schema, load, 7 analysis tasks)
├── 📝 RouteInsights.txt                                ← Written findings & recommendations
│
├── 📁 Assets/                                          ← Screenshots used in this README
│   ├── 🖼️ Dashboard.png
│   └── 🖼️ Dataset_Preview.png
│
└── 📄 README.md                                        ← Project documentation
```

---

## 🗂️ Dataset

The dataset contains **one row per flight** (100,000 records) with route, schedule, capacity and financial details.

![Dataset Preview](Assets/Dataset_Preview.png)

| Column | Type | Description |
|--------|------|-------------|
| `FlightID` | VARCHAR | Unique flight identifier (e.g. `FL100001`) |
| `RouteCode` | VARCHAR | Route as `ORIGIN-DESTINATION` (e.g. `DEL-IDR`) |
| `Origin` / `Destination` | CHAR(3) | IATA airport codes |
| `FlightDate` | DATE | Date of flight (source format `dd-mm-yyyy`) |
| `FlightDurationMins` | INT | Flight duration in minutes |
| `AircraftType` | VARCHAR | Airbus A320neo, A321neo, A220-300, Boeing 737-800, 737 MAX 8, 787-8 |
| `SeatsAvailable` | INT | Seat capacity of the flight |
| `SeatsSold` | INT | Seats sold on the flight |
| `Revenue` | DECIMAL | Revenue earned |
| `OperationalCost` | DECIMAL | Cost of operating the flight |

**Derived metrics used in the analysis**

```
Profit          = Revenue − OperationalCost
Seat Occupancy  = SeatsSold ÷ SeatsAvailable
Profit Margin % = Profit ÷ Revenue × 100
Revenue / Minute = Revenue ÷ FlightDurationMins
```

---

## 🔄 Project Workflow

```
AirlineRoutesData.csv  (100,000 flights)
       │
       ▼  CREATE TABLE + LOAD DATA INFILE  (MySQL)
  airline_routes  (indexed on RouteCode and FlightDate)
       │
       ├──▶  SQL Analysis  (SQL_Commands.sql)
       │     1. Top 10 most frequent routes
       │     2. Avg revenue / cost / profit per route
       │     3. Underperforming routes (avg profit < 0)
       │     4. Seat occupancy % per route
       │     5. Monthly profit trend per route
       │     6. Domestic vs international profitability
       │     7. Revenue per flight minute (RANK)
       │
       ├──▶  Power BI Dashboard
       │     ├── 3 slicers (Aircraft Type · Flight Month · Route Code)
       │     └── 5 visuals (Top 10 · Map · Gauge · Trend · Cost vs Revenue)
       │
       └──▶  RouteInsights.txt  →  findings & recommendations
```

---

## 🧮 SQL Analysis

All queries live in [`SQL_Commands.sql`](SQL_Commands.sql). The script creates the database and table, loads the CSV, and then runs the seven tasks.

| # | Task | Techniques Used |
|---|------|-----------------|
| 1 | Top 10 most frequent routes | `GROUP BY`, `COUNT`, `ORDER BY`, `LIMIT` |
| 2 | Average revenue, cost and profit per route | `AVG`, `ROUND`, calculated profit column |
| 3 | Underperforming routes | `HAVING AVG(Revenue − OperationalCost) < 0` |
| 4 | Seat occupancy (load factor) % per route | Weighted ratio `SUM(SeatsSold) / SUM(SeatsAvailable)` |
| 5 | Monthly profit trend per route | `DATE_FORMAT`, grouping by route and month |
| 6 | Domestic vs international profitability | Lookup table `airport_country`, double `JOIN`, `CASE WHEN` |
| 7 | Rank routes by revenue per minute | `RANK() OVER (...)` window function |

**Notes on the approach**

- **Load factor is weighted.** Occupancy is computed as total seats sold ÷ total seats available instead of averaging per-flight percentages, which gives a more accurate route-level figure.
- **Domestic vs international.** The dataset has no such column, so each airport is mapped to its country in an `airport_country` table. All 24 airports in the data are Indian, so every route is classified as **Domestic**; the query will work unchanged if foreign airports are added later.
- **Date handling.** Dates arrive as `dd-mm-yyyy` and are converted with `STR_TO_DATE(@d, '%d-%m-%Y')` during `LOAD DATA`.

---

## 📊 Power BI Dashboard

![SkyRoutes Route Profitability Dashboard](Assets/Dashboard.png)

### 🎛️ Slicers

| Slicer | Purpose |
|--------|---------|
| ✈️ **Aircraft Type** | Compare performance by aircraft model |
| 📅 **Flight Month** | Focus on a specific month |
| 🛣️ **Route Code** | Drill into a single route |

### 📊 Visuals

| Visual | Description |
|--------|-------------|
| **Top 10 routes by profit** | BLR-DEL (418.4M), DEL-BLR (384.65M), DEL-MAA (362.3M), MAA-DEL (311.43M), BOM-CCU (240.24M) lead the ranking |
| **Origin–destination map** | Bubble map across India; larger bubbles mark busier airports such as Delhi, Mumbai and Bengaluru |
| **Average occupancy rate** | Gauge reading **0.78**, with a **0.85** target marker |
| **Monthly profit trend** | Line chart of monthly network profit over the 24-month period |
| **Cost vs revenue per route** | Stacked columns of revenue and total cost for ten leading routes |

---

## 💡 Key Insights

| Insight | Value |
|---------|-------|
| ✈️ Flights analysed | **100,000** across **552 routes** (Jan 2025 – Dec 2026) |
| 💰 Total revenue | **130.78B** |
| 🧾 Total operating cost | **113.80B** |
| 📈 Total profit | **16.98B** (**13.0%** margin) |
| 🏆 Most profitable routes | **BLR-DEL** (418M), **DEL-BLR** (385M), **DEL-MAA** (362M), **MAA-DEL** (311M), **BOM-CCU** (240M) |
| 🛫 Top origin airports for profit | **Delhi, Bengaluru and Kolkata** |
| 🔻 Loss-making routes | **85 routes** lose money overall |
| ⚠️ Weakest routes | **PNQ-BOM** (−70.6M), **BOM-PNQ** (−66.4M), **HYD-MAA** (−36.2M) |
| 📉 Flights with cost above revenue | About **33%** of all individual flights |
| 💺 Average seat occupancy | About **78%**, steady across every aircraft type |
| 🥇 Most profitable aircraft | **Airbus A321neo** (6.81B) and **A320neo** (6.49B) |
| 🥀 Biggest drag | **Boeing 787-8**, losing **1.74B** in total |
| 📅 Peak / lowest profit month | **May 2026** (1.29B) / **Feb 2025** (0.27B) |

**What this means:** occupancy is almost identical across aircraft types, so differences in profit come from **cost and pricing**, not from demand.

---

## ✅ Recommendations

1. **Review Boeing 787-8 deployment and pricing** — it is the single largest source of losses despite similar occupancy to other aircraft.
2. **Rework or cut the Pune–Mumbai and Hyderabad–Chennai routes** — they are the weakest performers in the network.
3. **Protect and grow the top corridors** — Delhi–Bengaluru, Delhi–Chennai and Mumbai–Kolkata generate the most profit.
4. **Close the occupancy gap** — moving from 78% towards the 85% target would lift revenue without adding flights.
5. **Investigate loss-making flights** — about one in three flights costs more than it earns, so cost control on those departures has large upside.

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| 🐬 **MySQL** | Database creation, CSV loading and the seven analysis queries |
| 🟡 **Power BI Desktop** | Interactive dashboard, slicers, gauge, map and charts |
| 🗂️ **CSV / Excel** | Source dataset (100,000 records) |
| 🔀 **Git & GitHub** | Version control and project hosting |

---

## 🚀 How to Run

```
1. Install MySQL Server and Power BI Desktop (free).
2. Place Dataset/AirlineRoutesData.csv in MySQL's allowed uploads folder
   and update the file path in the LOAD DATA INFILE statement of SQL_Commands.sql.
3. Run SQL_Commands.sql in MySQL Workbench to build the table and view the results of all 7 tasks.
4. Open SkyRoutes_Routes_Profitability_Analysis.pbix in Power BI Desktop.
5. If prompted, re-point the data source to the CSV in the Dataset/ folder.
6. Use the Aircraft Type, Flight Month and Route Code slicers to explore.
```

> 💡 If `LOAD DATA INFILE` is blocked, check MySQL's `secure_file_priv` setting and use the folder it points to.

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

<div align="center">

### Neev Shankar

**🎓 Role:** Data Analyst \
**🛠️ Skills:** SQL (MySQL) · Power BI · Data Visualisation · Dashboard Design · Python

[![GitHub](https://img.shields.io/badge/GitHub-nivshankar-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/nivshankar)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Neev_Shankar-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/neev-shankar-610b12381)

</div>

---

<div align="center">

*Made with ❤️ and ☕ — Last updated: December 2026*

</div>
