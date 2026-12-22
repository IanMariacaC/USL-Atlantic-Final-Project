-- PostgreSQL: create the database usl_league_two first, then connect to it (this replaces CREATE DATABASE and USE).

CREATE TABLE Season (
    SeasonID    INT PRIMARY KEY,
    SeasonYear  INT NOT NULL UNIQUE,
    StartDate   DATE NOT NULL,
    EndDate     DATE NOT NULL,
    CHECK (EndDate > StartDate)
);

CREATE TABLE Club (
    ClubID      INT PRIMARY KEY,
    ClubName    VARCHAR(100) NOT NULL UNIQUE,
    City        VARCHAR(60) NOT NULL,
    State       CHAR(2) NOT NULL
);

CREATE TABLE Venue (
    VenueID     INT PRIMARY KEY,
    VenueName   VARCHAR(100) NOT NULL,
    City        VARCHAR(60) NOT NULL,
    State       CHAR(2) NOT NULL,
    Capacity    INT,
    UNIQUE (VenueName, City),
    CHECK (Capacity > 0)
);

CREATE TABLE Player (
    PlayerID    INT PRIMARY KEY,
    FirstName   VARCHAR(50) NOT NULL,
    LastName    VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Position    VARCHAR(20) NOT NULL,
    CHECK (Position IN ('Goalkeeper', 'Defender', 'Midfielder', 'Forward'))
);

CREATE TABLE Season_Club (
    SeasonID    INT NOT NULL,
    ClubID      INT NOT NULL,
    PRIMARY KEY (SeasonID, ClubID),
    FOREIGN KEY (SeasonID) REFERENCES Season (SeasonID),
    FOREIGN KEY (ClubID) REFERENCES Club (ClubID)
);

CREATE TABLE Roster (
    RosterID    INT PRIMARY KEY,
    PlayerID    INT NOT NULL,
    SeasonID    INT NOT NULL,
    ClubID      INT NOT NULL,
    StartDate   DATE NOT NULL,
    EndDate     DATE,
    UNIQUE (PlayerID, SeasonID, ClubID, StartDate),
    CHECK (EndDate >= StartDate),
    FOREIGN KEY (PlayerID) REFERENCES Player (PlayerID),
    FOREIGN KEY (SeasonID, ClubID) REFERENCES Season_Club (SeasonID, ClubID)
);

CREATE TABLE SoccerMatch (
    MatchID       INT PRIMARY KEY,
    SeasonID      INT NOT NULL,
    HomeClubID    INT NOT NULL,
    AwayClubID    INT NOT NULL,
    VenueID       INT NOT NULL,
    MatchDateTime TIMESTAMP NOT NULL,
    Stage         VARCHAR(10) NOT NULL DEFAULT 'Regular',
    HomeScore     INT,
    AwayScore     INT,
    CHECK (HomeClubID <> AwayClubID),
    CHECK (Stage IN ('Regular', 'Playoff')),
    CHECK ((HomeScore IS NULL AND AwayScore IS NULL)
        OR (HomeScore IS NOT NULL AND AwayScore IS NOT NULL
            AND HomeScore >= 0 AND AwayScore >= 0)),
    FOREIGN KEY (SeasonID, HomeClubID) REFERENCES Season_Club (SeasonID, ClubID),
    FOREIGN KEY (SeasonID, AwayClubID) REFERENCES Season_Club (SeasonID, ClubID),
    FOREIGN KEY (VenueID) REFERENCES Venue (VenueID)
);
