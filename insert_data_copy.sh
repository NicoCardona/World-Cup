#!/bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

PSQL="psql -X --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Leer las variables
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS

do
if [[ $YEAR != year ]]
then
  # get winner_id
  WINNER_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$WINNER'")

  # if not found
  if [[ -z $WINNER_ID ]]
  then
    # insert winner
    INSERT_WINNER_RESULT=$($PSQL"INSERT INTO teams(name) VALUES ('$WINNER')")
    if [[ $INSERT_WINNER_RESULT == "INSERT 0 1" ]]
    then
      echo Inserted into name, $WINNER
    fi
    # get new winner_id
    WINNER_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$WINNER'")
  fi

  # get opponent_id
  OPPONENT_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$OPPONENT'")

  if [[ -z $OPPONENT_ID ]]
  then
    INSERT_OPPONENT_RESULT=$($PSQL"INSERT INTO teams(name) VALUES('$OPPONENT')")
    if [[ $INSERT_OPPONENT_RESULT == "INSERT 0 1" ]]
    then
      echo Inserted into name, $OPPONENT
    fi
    OPPONENT_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$OPPONENT'")
  fi

  INSERT_OPPONENT_IN_GAMES=$($PSQL"INSERT INTO games(winner_id, opponent_id) VALUES($WINNER_ID, $OPPONENT_ID)")

  # insert values in games
  #INSERT_YEAR_RESULT=$($PSQL"INSERT INTO games(year, round, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_GOALS, $OPPONENT_GOALS) WHERE winner_id=$WINNER_ID AND opponent_id=$OPPONENT_ID")
  

  # update values

  # year
  INSERT_INTO=$($PSQL"UPDATE games SET year=$YEAR WHERE winner_id=$WINNER_ID AND opponent_id=$OPPONENT_ID")

  # round
  INSERT_INTO=$($PSQL"UPDATE games SET round='$ROUND' WHERE winner_id=$WINNER_ID AND opponent_id=$OPPONENT_ID")

  # winner_goals
  INSERT_INTO=$($PSQL"UPDATE games SET winner_goals=$WINNER_GOALS WHERE winner_id=$WINNER_ID AND opponent_id=$OPPONENT_ID")

  # opponent_goals
  INSERT_INTO=$($PSQL"UPDATE games SET opponent_goals=$OPPONENT_GOALS WHERE winner_id=$WINNER_ID AND opponent_id=$OPPONENT_ID")

  fi
done