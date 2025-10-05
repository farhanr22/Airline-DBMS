# Airline Database Management System

A complete database project modeling an airline's operations, implemented in MySQL. This repository contains the full [PDF report](Airline_DBMS_Report.pdf), [ER Diagram](Airline_DB_ERD.png), and the [SQL scripts](SQL) for schema creation, data insertion, and queries.

<p align="center">
    <img src="Airline_DB_ERD.png" align="center">
    <em align="center">Conceptual ER diagram of the database.</em>
</p>

## Overview

This assignment was part of my *Database Management Systems* course at the University of Kalyani. The objective was to model a real-world scenario and demonstrate the complete lifecycle of a database, from design to implementation and querying. Leaning into my interest in aviation, I chose to model the operations of an airline.

The database tracks several entities — Pilots, Aircraft (and their Types), Airports, Flights, Passengers (and their Luggage) — and captures the relationships between them.

For a detailed breakdown of the process, including the conversion from the ER model to the relational schema, please see the [Assignment Report (PDF)](Airline_DBMS_Report.pdf).

### Project Highlights

*   **Database used :** `MySQL`
*   **Entity-Relationship Model :** A detailed ER Diagram that visually depicts the entities and their relationships.
*   **Relational Schema :** A normalized database schema derived from the ER model.
*   **SQL Scripts :**
    *   **[`01_Schema.sql`](SQL/01_Schema.sql) :** DDL script to create all tables and relationships.
    *   **[`02_Data_Insertion.sql`](SQL/02_Data_Insertion.sql) :** DML script to populate with sample data.
    *   **[`03_Queries.sql`](SQL/03_Queries.sql) :** Collection of 13 queries answering operational questions.


## Setup and Usage

1.  **Prerequisites :** Ensure you have a running MySQL server.
2.  **Clone the repository:**
    ```bash
    git clone https://github.com/farhanr22/Airline-DBMS.git
    cd Airline-DBMS
    ```
3.  **Create and use the database :**
    ```sql
    -- In your MySQL client
    CREATE DATABASE airline_db;
    USE airline_db;
    ```
4.  **Create the schema :**
    ```sql
    -- In your MySQL client
    SOURCE SQL/01_Schema.sql;
    ```
5.  **Insert the data :**
    ```sql
    -- In your MySQL client
    SOURCE SQL/02_Data_Insertion.sql;
    ```
6.  **Run queries :** The database is now ready. You can explore the data using the queries found in [`SQL/03_Queries.sql`](SQL/03_Queries.sql).

## Query Showcase

Here are a few examples of the queries used to retrieve information from the database.

**Query :** Calculate passengers, revenue, and luggage weight for each flight.

```sql
SELECT
    F.FlightNo,
    COUNT(DISTINCT B.PassengerID) AS PassengerCount,
    SUM(F.TicketPrice) AS TotalRevenue,
    SUM(L.Weight) AS TotalLuggageWeight
FROM Flight F
LEFT JOIN Booked B ON F.FlightNo = B.FlightNo
LEFT JOIN Luggage L ON B.FlightNo = L.FlightNo AND B.PassengerID = L.PassengerID
GROUP BY F.FlightNo;

```
**Output :**
```
+----------+----------------+--------------+--------------------+
| FlightNo | PassengerCount | TotalRevenue | TotalLuggageWeight |
+----------+----------------+--------------+--------------------+
| KU101    |              3 |       450.00 |              35.50 |
| KU102    |              3 |       600.00 |              25.00 |
| KU103    |              2 |       240.00 |              18.00 |
+----------+----------------+--------------+--------------------+
```

**Query :** Find the aircraft manufacturer with the largest number of active aircraft *(with status "In Service" or "Available")*.

```sql
SELECT AT.Manufacturer, COUNT(A.AircraftID) AS ActiveCount
FROM Aircraft A, AircraftType AT
WHERE A.ModelID = AT.ModelID
  AND (A.Status = 'In Service' OR A.Status = 'Available')
GROUP BY AT.Manufacturer
ORDER BY ActiveCount DESC LIMIT 1;
```

**Output :**
```
+--------------+-------------+
| Manufacturer | ActiveCount |
+--------------+-------------+
| Boeing       |           3 |
+--------------+-------------+
```

## License

This project is licensed under the [MIT License](License).