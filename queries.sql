-- 1. Top 5 players by goals
select p.name as player_name, t.team_name, p.goals_scored, p.position
from players as p
join teams as t on p.team_id = t.team_id
order by p.goals_scored desc
limit 5;

-- 2. Top 3 players by goals per 1 million of salary
select p.name as player_name, t.team_name, p.goals_scored, p.salary,
       round(p.goals_scored * 1000000.0 / p.salary, 1) as value_for_money_ratio
from players as p
join teams as t on p.team_id = t.team_id
order by p.goals_scored * 1.0 / p.salary desc
limit 3;

-- 3. Wins, losses, draws and total goals for each team
select t.team_name, t.wins, t.losses, t.draws,
       sum(p.goals_scored) as total_goals, t.league_position
from teams as t
join players as p on t.team_id = p.team_id
group by t.team_id, t.team_name, t.wins, t.losses, t.draws, t.league_position
order by t.league_position;

-- 4. Who moved, from where, to where and for what fee
select p.name as player_name, ft.team_name as original_team,
       tt.team_name as new_team, tr.transfer_fee
from transfers as tr
join players as p on tr.player_id = p.player_id
join teams as ft on tr.from_team_id = ft.team_id
join teams as tt on tr.to_team_id = tt.team_id
order by p.name;

-- 5. More than 10 matches and fewer than 4 goals. Position is shown because defenders rarely score.
select p.name as player_name, t.team_name, p.position, p.matches_played, p.goals_scored
from players as p
join teams as t on t.team_id = p.team_id
where p.matches_played > 10 and p.goals_scored < 4
order by p.position, p.name;

-- 6. Top 3 teams by wins per 1 million of budget
select t.team_name, t.wins, t.budget,
       round(t.wins * 1000000.0 / t.budget, 2) as win_to_budget_ratio
from teams as t
order by t.wins * 1.0 / t.budget desc
limit 3;
