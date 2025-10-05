INSERT INTO Airport (Code, City, Country) VALUES
('CCU', 'Kolkata', 'India'),
('BOM', 'Mumbai', 'India'),
('DEL', 'Delhi', 'India'),
('BLR', 'Bangalore', 'India');


INSERT INTO AircraftType (ModelID, ModelName, Manufacturer, Capacity) VALUES
(1, 'A320', 'Airbus', 180),
(2, '747', 'Boeing', 400),
(3, '737-MAX', 'Boeing', 200),
(4, 'ATR 72', 'ATR', 70);


INSERT INTO Aircraft (AircraftID, BoughtAt, Status, ModelID) VALUES
(1, '2020-01-10', 'In Service', 1),
(2, '2020-06-15', 'Available', 1),
(3, '2019-11-20', 'In Service', 2),
(4, '2021-05-30', 'Under Repair', 2),
(5, '2020-07-25', 'In Service', 3),
(6, '2021-09-05', 'Available', 3),
(7, '2021-03-14', 'Under Repair', 4);


INSERT INTO Pilot (PilotID, Name, LicenseNo, DOB) VALUES
(1, 'Fast Flyer', 'LIC123', '1985-05-10'),
(2, 'Sky Voyager', 'LIC456', '1990-08-15'),
(3, 'Aero Navigator', 'LIC789', '1988-12-20');


INSERT INTO TypeRatedFor (PilotID, ModelID, HoursFlown) VALUES
(1, 1, 1500), 
(1, 3, 800),  
(2, 1, 2100), 
(2, 2, 750),  
(3, 2, 400), 
(3, 3, 200),
(3, 4, 1000);  


INSERT INTO Flight (FlightNo, DepartTime, ArrivalTime, TicketPrice, Captain, FirstOfficer, FliesTo, FliesFrom, FlownWith) VALUES
('KU101', '2024-11-10 10:00:00', '2024-11-10 12:00:00', 150.00, 1, 2, 'BOM', 'CCU', 1),
('KU102', '2024-11-11 15:00:00', '2024-11-11 18:00:00', 200.00, 2, 3, 'DEL', 'BOM', 3), 
('KU103', '2024-11-12 09:00:00', '2024-11-12 11:30:00', 120.00, 3, 1, 'BLR', 'DEL', 5);


INSERT INTO Passenger (PassengerID, Name, Email, Gender) VALUES
(1, 'Sky Traveler', 'skytrav@example.com', 'Female'),
(2, 'Quick Trip', 'quicktrip@example.com', 'Male'),
(3, 'Air Journey', 'journeyman@example.com', 'Male'),
(4, 'Travel Seeker', 'travseeker@example.com', 'Female'),
(5, 'Ticket Holder', 'tktholder@example.com', 'Female'),
(6, 'Trip Planner', 'tripper@example.com', 'Male'),
(7, 'Route Explorer', 'router@example.com', 'Female');


INSERT INTO Booked (PassengerID, FlightNo) VALUES
(1, 'KU101'), 
(2, 'KU101'), 
(3, 'KU102'), 
(4, 'KU102'), 
(5, 'KU103'), 
(6, 'KU103'), 
(1, 'KU102'), 
(7, 'KU101'); 


INSERT INTO Luggage (LuggageID, FlightNo, PassengerID, Status, Weight) VALUES
(1, 'KU101', 1, 'Checked In', 20.5), 
(2, 'KU101', 2, 'Checked In', 15.0), 
(3, 'KU102', 3, 'Checked In', 25.0), 
(4, 'KU102', 5, 'Customs Hold', 10.0),    
(5, 'KU103', 6, 'Checked In', 18.0); 