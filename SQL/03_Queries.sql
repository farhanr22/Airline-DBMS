-- Query 1 
-- Count the number of aircraft for each model type, including manufacturer names.
SELECT AT.Manufacturer, AT.ModelName, COUNT(A.AircraftID) AS AircraftCount
FROM Aircraft A, AircraftType AT
WHERE A.ModelID = AT.ModelID
GROUP BY AT.Manufacturer, AT.ModelName;


-- Query 2
-- Identify pilots who are certified to fly more than one aircraft type, along with their license numbers.
SELECT P.Name, P.LicenseNo, COUNT(TR.ModelID) AS TypeCount
FROM Pilot P, TypeRatedFor TR
WHERE P.PilotID = TR.PilotID
GROUP BY P.Name, P.LicenseNo
HAVING COUNT(TR.ModelID) > 1;


-- Query 3
-- Retrieve a complete list of all flight schedules, including flight numbers, departure and arrival locations, and times.
SELECT FlightNo, FliesFrom as `From`, FliesTo as `To`, DepartTime, ArrivalTime
FROM Flight;


-- Query 4
-- Calculate the number of passengers, total revenue, and total luggage weight for each flight.
SELECT F.FlightNo, 
       COUNT(DISTINCT B.PassengerID) AS PassengerCount, 
       SUM(F.TicketPrice) AS TotalRevenue, 
       SUM(L.Weight) AS TotalLuggageWeight
FROM Flight F
LEFT JOIN Booked B ON F.FlightNo = B.FlightNo
LEFT JOIN Luggage L ON B.FlightNo = L.FlightNo AND B.PassengerID = L.PassengerID
GROUP BY F.FlightNo;


-- Query 5
-- List all passengers who have booked more than one flight, along with the count of their bookings.
SELECT P.Name, COUNT(B.FlightNo) AS FlightCount
FROM Passenger P, Booked B
WHERE P.PassengerID = B.PassengerID
GROUP BY P.Name
HAVING COUNT(B.FlightNo) > 1;


-- Query 6
-- Retrieve the flight schedule for a specific airport [BOM], showing all incoming and outgoing flights.
SELECT F.FlightNo, F.DepartTime, F.ArrivalTime, F.FliesFrom as `FROM`, FliesTo as `To`
FROM Flight F
WHERE F.FliesFrom = 'BOM' OR F.FliesTo = 'BOM';


-- Query 7
-- Count the number of aircraft categorized by their current operational status (In Service, Available, Under Repair).
SELECT A.Status, COUNT(A.AircraftID) AS AircraftCount
FROM Aircraft A
GROUP BY A.Status;


-- Query 8
-- Rank pilots based on their experience and display their names and total hours flown.
SELECT P.Name, SUM(TR.HoursFlown) AS TotalFlightHours
FROM Pilot P, TypeRatedFor TR
WHERE P.PilotID = TR.PilotID
GROUP BY P.Name ORDER BY TotalFlightHours DESC;


-- Query 9
-- Retrieve the details and total flight hours of the oldest pilot.
SELECT P.Name, P.LicenseNo, P.DOB, SUM(TR.HoursFlown) as TotalFlightHours
FROM Pilot P, TypeRatedFor TR
WHERE P.PilotID = TR.PilotID
GROUP BY P.PilotID
HAVING P.DOB = (SELECT MIN(DOB) FROM Pilot);


-- Query 10
-- List all passengers arriving at Delhi, including their names and arrival times.
SELECT DISTINCT PA.Name, F.ArrivalTime
FROM Passenger PA, Booked B, Flight F
WHERE PA.PassengerID = B.PassengerID 
    AND B.FlightNo = F.FlightNo
    AND F.FliesTo = (SELECT Code FROM Airport WHERE City = 'Delhi');


-- Query 11
-- List passengers with luggage exceeding 15 kg, including their names, emails, flight numbers, and the amount by which their luggage is overweight.
SELECT P.Name, P.EMail, L.FlightNo, L.LuggageID AS L_ID, L.Weight as Weight, (L.Weight - 15) as AboveLimit 
FROM Passenger P, Luggage L
WHERE P.PassengerID = L.PassengerID AND L.Weight > 15;


-- Query 12
-- Find the aircraft manufacturer with the largest number of active aircraft (with status "In Service" or "Available").
SELECT AT.Manufacturer, COUNT(A.AircraftID) AS ActiveCount
FROM Aircraft A, AircraftType AT
WHERE A.ModelID = AT.ModelID
  AND (A.Status = 'In Service' OR A.Status = 'Available')
GROUP BY AT.Manufacturer
ORDER BY ActiveCount DESC LIMIT 1;


-- Query 13
-- Calculate the airline-wide Load Factor (considering passenger hours instead of passenger kilometers).
SELECT
    SUM(Duration * NumberOfPassengers) / 
    SUM(Duration * Capacity) * 100 as 'Load Factor'
FROM 
    (
        SELECT 
            F.FlightNo, 
            COUNT(B.PassengerID) AS NumberOfPassengers, 
            AT.capacity AS Capacity, 
            TIMESTAMPDIFF(HOUR, F.departtime, F.arrivaltime) AS Duration  
        FROM 
            Flight F 
        LEFT JOIN 
            Booked B ON F.FlightNo = B.FlightNo 
        LEFT JOIN 
            Aircraft A ON F.FlownWith = A.AircraftID 
        LEFT JOIN 
            AircraftType AT ON A.ModelID = AT.ModelID 
        GROUP BY 
            F.FlightNo
    ) AS Subquery;