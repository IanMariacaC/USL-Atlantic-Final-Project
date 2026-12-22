-- View: league standings
CREATE VIEW SeasonStandings AS
WITH results AS (
    SELECT SeasonID, HomeClubID AS ClubID, HomeScore AS GF, AwayScore AS GA
    FROM SoccerMatch
    WHERE Stage = 'Regular' AND HomeScore IS NOT NULL
    UNION ALL
    SELECT SeasonID, AwayClubID, AwayScore, HomeScore
    FROM SoccerMatch
    WHERE Stage = 'Regular' AND HomeScore IS NOT NULL
)
SELECT r.SeasonID,
       c.ClubName,
       COUNT(*)                                            AS Played,
       SUM(CASE WHEN r.GF > r.GA THEN 1 ELSE 0 END)        AS Wins,
       SUM(CASE WHEN r.GF = r.GA THEN 1 ELSE 0 END)        AS Draws,
       SUM(CASE WHEN r.GF < r.GA THEN 1 ELSE 0 END)        AS Losses,
       SUM(r.GF)                                           AS GoalsFor,
       SUM(r.GA)                                           AS GoalsAgainst,
       SUM(CASE WHEN r.GF > r.GA THEN 3
                WHEN r.GF = r.GA THEN 1 ELSE 0 END)        AS Points
FROM results r
JOIN Club c ON c.ClubID = r.ClubID
GROUP BY r.SeasonID, c.ClubName;

-- View demo
SELECT * FROM SeasonStandings
WHERE SeasonID = 2
ORDER BY Points DESC, (GoalsFor - GoalsAgainst) DESC, ClubName;

-- Procedure: record a match score
CREATE PROCEDURE RecordMatchResult(p_match_id INT, p_home INT, p_away INT)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_home < 0 OR p_away < 0 THEN
        RAISE EXCEPTION 'Scores cannot be negative';
    END IF;
    UPDATE SoccerMatch
    SET HomeScore = p_home, AwayScore = p_away
    WHERE MatchID = p_match_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Match % does not exist', p_match_id;
    END IF;
END;
$$;

-- Procedure demo
INSERT INTO SoccerMatch (MatchID, SeasonID, HomeClubID, AwayClubID, VenueID, MatchDateTime, Stage)
VALUES (15, 2, 2, 3, 2, '2026-07-25 18:00:00', 'Regular');

CALL RecordMatchResult(15, 3, 1);

SELECT MatchID, HomeScore, AwayScore FROM SoccerMatch WHERE MatchID = 15;

-- Procedure demo (fails: no such match)
CALL RecordMatchResult(999, 1, 0);

DELETE FROM SoccerMatch WHERE MatchID = 15;

-- Trigger function: block overlapping rosters
CREATE FUNCTION check_roster_overlap() RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM Roster r
        WHERE r.PlayerID = NEW.PlayerID
          AND r.RosterID <> NEW.RosterID
          AND NEW.StartDate <= COALESCE(r.EndDate, DATE '9999-12-31')
          AND r.StartDate   <= COALESCE(NEW.EndDate, DATE '9999-12-31')
    ) THEN
        RAISE EXCEPTION 'Player % already has a roster entry overlapping these dates', NEW.PlayerID;
    END IF;
    RETURN NEW;
END;
$$;

-- Trigger: check before each roster change
CREATE TRIGGER trg_roster_no_overlap
BEFORE INSERT OR UPDATE ON Roster
FOR EACH ROW
EXECUTE FUNCTION check_roster_overlap();

-- Trigger demo (fails: overlap)
INSERT INTO Roster (RosterID, PlayerID, SeasonID, ClubID, StartDate, EndDate)
VALUES (27, 1, 1, 9, '2025-06-01', '2025-07-15');

-- Trigger demo (succeeds)
INSERT INTO Roster (RosterID, PlayerID, SeasonID, ClubID, StartDate, EndDate)
VALUES (27, 1, 2, 7, '2026-08-02', NULL);

SELECT RosterID, PlayerID, ClubID, StartDate FROM Roster WHERE RosterID = 27;

DELETE FROM Roster WHERE RosterID = 27;
