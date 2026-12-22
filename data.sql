INSERT INTO Season (SeasonID, SeasonYear, StartDate, EndDate) VALUES
(1, 2025, '2025-05-01', '2025-08-02'),
(2, 2026, '2026-05-01', '2026-08-01');

INSERT INTO Club (ClubID, ClubName, City, State) VALUES
(1, 'Delaware FC', 'Wilmington', 'DE'),
(2, 'Eagle FC', 'Mechanicsburg', 'PA'),
(3, 'LVU Rush', 'Allentown', 'PA'),
(4, 'Ocean City Nor''easters', 'Ocean City', 'NJ'),
(5, 'Pennsylvania Classics', 'Lancaster', 'PA'),
(6, 'Philadelphia Lone Star', 'Philadelphia', 'PA'),
(7, 'Reading United', 'Reading', 'PA'),
(8, 'Real Central New Jersey', 'Princeton', 'NJ'),
(9, 'West Chester United', 'West Chester', 'PA');

INSERT INTO Venue (VenueID, VenueName, City, State, Capacity) VALUES
(1, 'Riverfront Field', 'Wilmington', 'DE', 1200),
(2, 'Summit Park', 'Mechanicsburg', 'PA', 900),
(3, 'Valley Stadium', 'Allentown', 'PA', 2000),
(4, 'Shoreline Field', 'Ocean City', 'NJ', 1500),
(5, 'Heritage Grounds', 'Lancaster', 'PA', 800),
(6, 'Liberty Field', 'Philadelphia', 'PA', 1100),
(7, 'Mill Street Stadium', 'Reading', 'PA', 2500),
(8, 'Garden State Park', 'Princeton', 'NJ', 1000),
(9, 'Oak Hollow Field', 'West Chester', 'PA', 1800);

INSERT INTO Player (PlayerID, FirstName, LastName, DateOfBirth, Position) VALUES
(1, 'Liam', 'Carter', '2003-01-01', 'Goalkeeper'),
(2, 'Noah', 'Bennett', '2004-06-08', 'Defender'),
(3, 'Mateo', 'Alvarez', '2005-11-15', 'Midfielder'),
(4, 'Ethan', 'Brooks', '2006-04-22', 'Forward'),
(5, 'Lucas', 'Moreno', '2003-09-01', 'Goalkeeper'),
(6, 'Owen', 'Parker', '2004-02-08', 'Defender'),
(7, 'Elijah', 'Foster', '2005-07-15', 'Midfielder'),
(8, 'Diego', 'Ramos', '2006-12-22', 'Forward'),
(9, 'Caleb', 'Turner', '2003-05-01', 'Goalkeeper'),
(10, 'Julian', 'Hayes', '2004-10-08', 'Defender'),
(11, 'Aiden', 'Cole', '2005-03-15', 'Midfielder'),
(12, 'Marco', 'Silva', '2006-08-22', 'Forward'),
(13, 'Isaac', 'Morgan', '2003-01-01', 'Goalkeeper'),
(14, 'Adrian', 'Cruz', '2004-06-08', 'Defender'),
(15, 'Nathan', 'Reed', '2005-11-15', 'Midfielder'),
(16, 'Samuel', 'Okafor', '2006-04-22', 'Forward'),
(17, 'Gabriel', 'Santos', '2003-09-01', 'Goalkeeper'),
(18, 'Henry', 'Walsh', '2004-02-08', 'Defender');

INSERT INTO Season_Club (SeasonID, ClubID) VALUES
(1, 1),
(1, 3),
(1, 4),
(1, 7),
(1, 8),
(1, 9),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9);

INSERT INTO Roster (RosterID, PlayerID, SeasonID, ClubID, StartDate, EndDate) VALUES
(1, 1, 1, 7, '2025-05-01', '2025-08-02'),
(2, 3, 1, 9, '2025-05-01', '2025-08-02'),
(3, 5, 1, 4, '2025-05-01', '2025-08-02'),
(4, 7, 1, 1, '2025-05-01', '2025-08-02'),
(5, 9, 1, 3, '2025-05-01', '2025-08-02'),
(6, 11, 1, 8, '2025-05-01', '2025-08-02'),
(7, 1, 2, 1, '2026-05-01', '2026-08-01'),
(8, 2, 2, 1, '2026-05-01', '2026-08-01'),
(9, 3, 2, 2, '2026-05-01', '2026-08-01'),
(10, 4, 2, 2, '2026-05-01', '2026-06-10'),
(11, 5, 2, 3, '2026-05-01', '2026-08-01'),
(12, 6, 2, 3, '2026-05-01', '2026-08-01'),
(13, 7, 2, 4, '2026-05-01', '2026-08-01'),
(14, 8, 2, 4, '2026-05-01', '2026-08-01'),
(15, 9, 2, 5, '2026-05-01', '2026-08-01'),
(16, 10, 2, 5, '2026-05-01', '2026-08-01'),
(17, 11, 2, 6, '2026-05-01', '2026-08-01'),
(18, 12, 2, 6, '2026-05-01', '2026-08-01'),
(19, 13, 2, 7, '2026-05-01', '2026-08-01'),
(20, 14, 2, 7, '2026-05-01', '2026-08-01'),
(21, 15, 2, 8, '2026-05-01', '2026-08-01'),
(22, 16, 2, 8, '2026-05-01', '2026-08-01'),
(23, 17, 2, 9, '2026-05-01', '2026-08-01'),
(24, 18, 2, 9, '2026-05-01', '2026-08-01'),
(25, 4, 2, 7, '2026-06-11', '2026-08-01');

INSERT INTO SoccerMatch (MatchID, SeasonID, HomeClubID, AwayClubID, VenueID, MatchDateTime, Stage, HomeScore, AwayScore) VALUES
(1, 1, 7, 9, 7, '2025-05-17 19:00:00', 'Regular', 2, 1),
(2, 1, 4, 1, 4, '2025-06-07 18:00:00', 'Regular', 3, 0),
(3, 2, 1, 2, 1, '2026-05-09 18:00:00', 'Regular', 1, 1),
(4, 2, 3, 4, 3, '2026-05-09 19:00:00', 'Regular', 0, 2),
(5, 2, 5, 6, 5, '2026-05-16 18:30:00', 'Regular', 2, 1),
(6, 2, 7, 8, 7, '2026-05-16 19:00:00', 'Regular', 3, 1),
(7, 2, 9, 1, 9, '2026-05-23 19:00:00', 'Regular', 4, 0),
(8, 2, 2, 7, 2, '2026-06-06 18:00:00', 'Regular', 0, 1),
(9, 2, 4, 9, 4, '2026-06-13 19:00:00', 'Regular', 2, 2),
(10, 2, 6, 3, 6, '2026-06-20 18:00:00', 'Regular', 1, 0),
(11, 2, 8, 5, 8, '2026-06-27 17:00:00', 'Regular', NULL, NULL),
(12, 2, 9, 7, 9, '2026-07-18 19:00:00', 'Playoff', 2, 1);
