#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Do not change code above this line. Use the PSQL variable above to query your database.

# 1. Total goals by all winning teams
echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games;")"

# 2. Total goals in all games (both teams)
echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;")"

# 3. Average goals by winning teams
echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$($PSQL "SELECT AVG(winner_goals) FROM games;")"

# 4. Average goals by winning teams (rounded to 2 decimal places)
echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(winner_goals), 2) FROM games;")"

# 5. Average goals by both teams per game
echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games;")"

# 6. Most goals scored by one team in a single game
echo -e "\nMost goals scored in a single game by one team:"
echo "$($PSQL "SELECT MAX(winner_goals) FROM games;")"

# 7. Number of games where winning team scored more than 2 goals
echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2;")"

# 8. Name of the team that won the 2018 World Cup
echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT name FROM teams JOIN games ON teams.team_id = games.winner_id WHERE year=2018 AND round='Final';")"

# 9. List of teams in 2014 'Eighth-Final' round (distinct, alphabetically)
echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$($PSQL "SELECT DISTINCT name FROM teams
               JOIN games ON teams.team_id = games.winner_id
               WHERE year=2014 AND round='Eighth-Final'
               UNION
               SELECT DISTINCT name FROM teams
               JOIN games ON teams.team_id = games.opponent_id
               WHERE year=2014 AND round='Eighth-Final'
               ORDER BY name;")"

# 10. List of unique winning team names (alphabetical)
echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL "SELECT DISTINCT name FROM teams
               JOIN games ON teams.team_id = games.winner_id
               ORDER BY name;")"

# 11. Year and team name of each champion (final round winner)
echo -e "\nYear and team name of all the champions:"
echo "$($PSQL "SELECT year || '|' || name FROM games
               JOIN teams ON teams.team_id = games.winner_id
               WHERE round='Final'
               ORDER BY year;")"

# 12. List of teams starting with 'Co'
echo -e "\nList of teams that start with 'Co':"
echo "$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%' ORDER BY name;")"
