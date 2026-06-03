CREATE DATABASE Airport
GO

USE Airport
GO

CREATE TABLE Passengers
(
PassengerId INT IDENTITY(1,1) PRIMARY KEY,
FirstName NVARCHAR(30) NOT NULL,
LastName NVARCHAR(30) NOT NULL,
PassportNumber NVARCHAR(20) NOT NULL
);

CREATE TABLE Flights
(
    FlightId INT IDENTITY PRIMARY KEY,
    FlightNumber NVARCHAR(10) NOT NULL,
    DepartureCity NVARCHAR(50) NOT NULL,
    ArrivalCity NVARCHAR(50) NOT NULL,
    DepartureTime DATETIME NOT NULL,
    ArrivalTime DATETIME NOT NULL,
    BusinessSeats INT NOT NULL,
    EconomySeats INT NOT NULL
);

CREATE TABLE Tickets
(
    TicketId INT IDENTITY PRIMARY KEY,
    PassengerId INT NOT NULL REFERENCES Passengers(PassengerId),
    FlightId INT NOT NULL REFERENCES Flights(FlightId),
    TicketClass NVARCHAR(20) NOT NULL,
    Price MONEY NOT NULL,
    PurchaseDate DATE NOT NULL
);

INSERT INTO Passengers VALUES
('Ivan', 'Petrov', 'AA123456'),
('Anna', 'Ivanova', 'BB654321'),
('John', 'Smith', 'CC987654'),
('Olena', 'Koval', 'DD456789'),
('Maksym', 'Bondar', 'EE741258');

INSERT INTO Flights VALUES
('PS101', 'Odesa', 'Kyiv', '2026-06-10 08:00', '2026-06-10 09:10', 10, 100),
('PS102', 'Odesa', 'Lviv', '2026-06-10 10:00', '2026-06-10 12:30', 5, 80),
('PS103', 'Kyiv', 'Warsaw', '2026-06-11 09:00', '2026-06-11 11:50', 8, 90),
('PS104', 'Kyiv', 'London', '2026-06-11 14:00', '2026-06-11 18:30', 3, 70),
('PS105', 'Odesa', 'Kyiv', '2026-06-12 16:00', '2026-06-12 17:10', 6, 95);

INSERT INTO Tickets VALUES
(1,1,'Business',5000,'2026-06-01'),
(2,1,'Economy',2500,'2026-06-01'),
(3,2,'Economy',3000,'2026-06-02'),
(4,3,'Business',7000,'2026-06-03'),
(5,4,'Economy',2200,'2026-06-04'),
(1,5,'Economy',2500,'2026-06-05'),
(2,5,'Business',5500,'2026-06-05');

SELECT * FROM Flights WHERE ArrivalCity = 'Kyiv' AND CAST(DepartureTime AS DATE) = '2026-06-10' ORDER BY DepartureTime

SELECT TOP 1 *, DATEDIFF(MINUTE, DepartureTime, ArrivalTime) AS FlightDuration FROM Flights
ORDER BY FlightDuration DESC

SELECT * FROM Flights WHERE DATEDIFF(HOUR, DepartureTime, ArrivalTime) > 2

SELECT ArrivalCity, COUNT(*) AS FlightsCount FROM Flights GROUP BY ArrivalCity

SELECT TOP 1 ArrivalCity, COUNT(*) AS FlightsCount FROM Flights
GROUP BY ArrivalCity ORDER BY FlightsCount DESC

SELECT ArrivalCity, COUNT(*) AS FlightsCount, (SELECT COUNT(*) FROM Flights WHERE MONTH(DepartureTime) = 6)
AS TotalFlightsInMonth FROM Flights WHERE MONTH(DepartureTime) = 10 GROUP BY ArrivalCity

SELECT * 
FROM Flights
WHERE CAST(DepartureTime AS DATE) = CAST(GETDATE() AS DATE)
AND BusinessSeats > 
(
    SELECT COUNT(*) 
    FROM Tickets 
    WHERE Tickets.FlightId = Flights.FlightId 
    AND TicketClass = 'Business'
)

SELECT COUNT(TicketId) AS SoldTickets, SUM(Price) AS TotalAmount FROM Tickets WHERE PurchaseDate = '2026-06-05'

SELECT Flights.FlightNumber, COUNT(Tickets.TicketId) AS SoldTickets
FROM Flights LEFT JOIN Tickets ON Flights.FlightId = Tickets.FlightId
WHERE CAST(Flights.DepartureTime AS DATE) = '2026-06-10'
GROUP BY Flights.FlightNumber

SELECT FlightNumber, ArrivalCity FROM Flights

