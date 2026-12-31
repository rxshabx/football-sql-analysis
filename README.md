# Football SQL analysis

Six SQL queries on football data, inspired by "Moneyball". They look for high-performing players, teams that do well on a small budget, and players who may be underperforming.

The original write-up is in my [portfolio](https://almondine-tarp-b10.notion.site/Football-Strategic-Analytics-SQL-Data-Deep-Dive-2e32f6225221809e866fdfccbfa29c77). This version runs on a small set of made-up teams and players.

All six are in [queries.sql](queries.sql):

1. Who scores the most
2. Who scores the most for their salary
3. Results and total goals for each team
4. Who moved, between which teams and for what fee
5. Players with more than 10 matches and fewer than 4 goals
6. Which teams win the most for their budget

Query 5 needs care. In the sample data, two of the four players it lists are defenders, who are not paid to score. That is why the query shows position.

## Run it

You need Python 3. There is nothing to install.

```
python run.py
```
