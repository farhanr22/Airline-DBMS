CREATE TABLE Pilot (
    PilotID INT PRIMARY KEY,
    Name VARCHAR(100),
    LicenseNo VARCHAR(50),
    DOB DATE
);

CREATE TABLE AircraftType (
    ModelID INT PRIMARY KEY,
    ModelName VARCHAR(100),
    Manufacturer VARCHAR(100),
    Capacity INT
);

CREATE TABLE Aircraft (
    AircraftID INT PRIMARY KEY,
    BoughtAt DATE,
    Status VARCHAR(50),
    ModelID INT,
    FOREIGN KEY (ModelID) REFERENCES AircraftType(ModelID)
);

CREATE TABLE Airport (
    Code VARCHAR(10) PRIMARY KEY,
    City VARCHAR(100),
    Country VARCHAR(100)
);

CREATE TABLE Flight (
    FlightNo VARCHAR(10) PRIMARY KEY,
    DepartTime DATETIME,
    ArrivalTime DATETIME,
    TicketPrice DECIMAL(10, 2),
    Captain INT,
    FirstOfficer INT,
    FliesTo VARCHAR(10),
    FliesFrom VARCHAR(10),
    FlownWith INT,
    FOREIGN KEY (Captain) REFERENCES Pilot(PilotID),
    FOREIGN KEY (FirstOfficer) REFERENCES Pilot(PilotID),
    FOREIGN KEY (FliesTo) REFERENCES Airport(Code),
    FOREIGN KEY (FliesFrom) REFERENCES Airport(Code),
    FOREIGN KEY (FlownWith) REFERENCES Aircraft(AircraftID)
);

CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Gender VARCHAR(10)
);

CREATE TABLE Luggage (
    LuggageID INT,
    FlightNo VARCHAR(10),
    PassengerID INT,
    PRIMARY KEY (LuggageID, FlightNo, PassengerID),
    Status VARCHAR(50),
    Weight DECIMAL(10, 2),
    FOREIGN KEY (FlightNo) REFERENCES Flight(FlightNo),
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID)
);

CREATE TABLE TypeRatedFor (
    PilotID INT,
    ModelID INT,
    PRIMARY KEY (PilotID, ModelID),
    HoursFlown INT,
    FOREIGN KEY (PilotID) REFERENCES Pilot(PilotID),
    FOREIGN KEY (ModelID) REFERENCES AircraftType(ModelID)
);

CREATE TABLE Booked (
    PassengerID INT,
    FlightNo VARCHAR(10),
    PRIMARY KEY (PassengerID, FlightNo),
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
    FOREIGN KEY (FlightNo) REFERENCES Flight(FlightNo)
);