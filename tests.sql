INSERT INTO SoccerMatch (MatchID, SeasonID, HomeClubID, AwayClubID, VenueID, MatchDateTime, Stage, HomeScore, AwayScore)
VALUES (14, 2, 2, 3, 2, '2026-07-11 18:00:00', 'Regular', NULL, NULL);

SELECT MatchID, HomeClubID, AwayClubID, Stage, MatchDateTime
FROM SoccerMatch
WHERE MatchID = 14;

DELETE FROM SoccerMatch WHERE MatchID = 14;

INSERT INTO Player (PlayerID, FirstName, LastName, DateOfBirth, Position)
VALUES (20, 'Test', 'Coach', '2000-01-01', 'Coach');

DELETE FROM Club WHERE ClubID = 1;
