-- Made-up teams and players, only so the six queries can run.
CREATE TABLE teams (team_id INTEGER PRIMARY KEY, team_name TEXT, wins INTEGER, losses INTEGER,
                    draws INTEGER, league_position INTEGER, budget INTEGER);
CREATE TABLE players (player_id INTEGER PRIMARY KEY, name TEXT, position TEXT, team_id INTEGER,
                      goals_scored INTEGER, assists INTEGER, matches_played INTEGER, salary INTEGER);
CREATE TABLE transfers (transfer_id INTEGER PRIMARY KEY, player_id INTEGER, from_team_id INTEGER,
                        to_team_id INTEGER, transfer_fee INTEGER);
INSERT INTO teams VALUES
 (1,'Harbour City',22,5,7,1,180000000),
 (2,'Northgate',19,8,7,2,95000000),
 (3,'Riverside',15,11,8,3,60000000),
 (4,'Old Mill',9,17,8,4,70000000);
INSERT INTO players VALUES
 (1,'A. Mendes','Forward',1,24,7,33,9000000),
 (2,'K. Osei','Midfielder',1,8,12,31,6000000),
 (3,'T. Lindqvist','Defender',1,2,3,30,4500000),
 (4,'R. Dutta','Forward',2,18,5,34,3200000),
 (5,'J. Novak','Midfielder',2,6,9,29,2800000),
 (6,'P. Laurent','Forward',2,3,1,12,2500000),
 (7,'S. Kimura','Forward',3,15,4,32,1500000),
 (8,'D. Achterberg','Midfielder',3,5,8,30,1400000),
 (9,'M. Sow','Defender',3,1,2,33,1200000),
 (10,'L. Ferri','Forward',4,9,3,28,2600000),
 (11,'O. Brandt','Midfielder',4,3,4,27,1900000),
 (12,'E. Kaya','Forward',4,2,0,8,1700000);
INSERT INTO transfers VALUES (1,4,4,2,12000000),(2,7,2,3,4000000),(3,10,3,4,6500000);
