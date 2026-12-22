-- Create: new player
INSERT INTO Player (PlayerID, FirstName, LastName, DateOfBirth, Position)
VALUES (19, 'Noah', 'Bennett', '2004-03-15', 'Midfielder');

-- Create: add player to roster
INSERT INTO Roster (RosterID, PlayerID, SeasonID, ClubID, StartDate, EndDate)
VALUES (26, 19, 2, 1, '2026-05-01', NULL);

-- Create: new match
INSERT INTO SoccerMatch (MatchID, SeasonID, HomeClubID, AwayClubID, VenueID, MatchDateTime, Stage, HomeScore, AwayScore)
VALUES (13, 2, 2, 3, 2, '2026-07-04 18:00:00', 'Regular', NULL, NULL);

-- Read: Delaware FC roster
SELECT p.FirstName, p.LastName, p.Position, r.StartDate
FROM Roster r
JOIN Player p ON p.PlayerID = r.PlayerID
WHERE r.SeasonID = 2 AND r.ClubID = 1 AND r.EndDate IS NULL;

-- Read: unplayed matches
SELECT MatchID, MatchDateTime, HomeClubID, AwayClubID
FROM SoccerMatch
WHERE HomeScore IS NULL
ORDER BY MatchDateTime;

-- Update: record a score
UPDATE SoccerMatch
SET HomeScore = 2, AwayScore = 2
WHERE MatchID = 11;

-- Update: change position
UPDATE Player
SET Position = 'Forward'
WHERE PlayerID = 19;

-- Update: reschedule match
UPDATE SoccerMatch
SET MatchDateTime = '2026-07-04 19:30:00'
WHERE MatchID = 13;

-- Delete: roster entry
DELETE FROM Roster
WHERE RosterID = 26;

-- Delete: player
DELETE FROM Player
WHERE PlayerID = 19;

-- Delete: canceled match
DELETE FROM SoccerMatch
WHERE MatchID = 13;

-- Query 1: Forwards by last name
SELECT FirstName, LastName, Position, DateOfBirth
FROM Player
WHERE Position = 'Forward'
ORDER BY LastName;

-- Query 2: matches with home club
SELECT m.MatchID, c.ClubName AS HomeClub, m.MatchDateTime, m.Stage
FROM SoccerMatch m
INNER JOIN Club c ON c.ClubID = m.HomeClubID
WHERE m.SeasonID = 2
ORDER BY m.MatchDateTime;

-- Query 3: match results (4 tables)
SELECT m.MatchID,
       h.ClubName AS HomeClub,
       a.ClubName AS AwayClub,
       v.VenueName,
       m.HomeScore,
       m.AwayScore
FROM SoccerMatch m
JOIN Club h  ON h.ClubID  = m.HomeClubID
JOIN Club a  ON a.ClubID  = m.AwayClubID
JOIN Venue v ON v.VenueID = m.VenueID
WHERE m.HomeScore IS NOT NULL
ORDER BY m.MatchID;

-- Query 4: players per club
SELECT c.ClubName, COUNT(r.PlayerID) AS PlayersOnRoster
FROM Roster r
JOIN Club c ON c.ClubID = r.ClubID
WHERE r.SeasonID = 2
GROUP BY c.ClubName
ORDER BY PlayersOnRoster DESC, c.ClubName;

-- Query 5: venues above average capacity
SELECT VenueName, City, Capacity
FROM Venue
WHERE Capacity > (SELECT AVG(Capacity) FROM Venue)
ORDER BY Capacity DESC;
