use cts;
CREATE TABLE b_players (
    pl_id BIGINT,
    match_id INT,
    pl_name VARCHAR(30),
    pl_type VARCHAR(20),
    PRIMARY KEY (pl_id, match_id)
);
INSERT INTO b_players VALUES
(111, 1, 'Virat', 'Batter'),
(112, 2, 'sachin', 'Batter'),
(113, 1, 'Bumrah', 'Bowler'),
(114, 1, 'Rohit', 'Batter');

CREATE TABLE players (
    pl_id BIGINT PRIMARY KEY,
    pl_name VARCHAR(30),
    pl_type VARCHAR(20)
);

INSERT INTO players VALUES
(111, 'Virat',  'Batter'),
(112, 'Bumrah', 'Bowler'),
(113, 'Rohit',  'Batter');

CREATE TABLE player_match (
    pl_id BIGINT,
    match_id INT,
    PRIMARY KEY (pl_id, match_id)
);

INSERT INTO player_match VALUES
(111, 1),
(111, 2),
(112, 1),
(113, 1),
(113, 3);


