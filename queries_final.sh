#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Do not change code above this line. Use the PSQL variable above to query your database.

echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games")"

echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(winner_goals+opponent_goals) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$($PSQL "SELECT AVG(winner_goals) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(winner_goals),2) FROM games")"

echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(winner_goals+opponent_goals) FROM games")"

echo -e "\nMost goals scored in a single game by one team:"
MAX_GOALS_WINNERS="$($PSQL "SELECT MAX(winner_goals) FROM games")"
MAX_GOALS_OPPONENTS="$($PSQL "SELECT MAX(opponent_goals) FROM games")"

if [[ $MAX_GOALS_WINNERS -gt $MAX_GOALS_OPPONENTS ]]
then
    echo "$MAX_GOALS_WINNERS"
else
    echo "$MAX_GOALS_OPPONENTS"
fi

echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2")"

echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT name FROM teams RIGHT JOIN games ON team_id=winner_id WHERE round='Final' AND year=2018;")"

echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$($PSQL"SELECT name FROM games LEFT JOIN teams ON winner_id=team_id WHERE round='Eighth-Final' AND year=2014 UNION ALL SELECT name FROM games LEFT JOIN teams ON opponent_id=team_id WHERE round='Eighth-Final' AND year=2014 ORDER BY name")"

echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL"SELECT DISTINCT name FROM teams RIGHT JOIN games ON team_id=winner_id ORDER BY name")"

echo -e "\nYear and team name of all the champions:"
echo "$($PSQL"SELECT year, name FROM teams FULL JOIN games ON team_id=winner_id WHERE round='Final' ORDER BY year")"

echo -e "\nList of teams that start with 'Co':"
echo "$($PSQL"SELECT name FROM teams WHERE name LIKE 'Co%'")"
