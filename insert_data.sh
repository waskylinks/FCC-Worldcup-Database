#! /bin/bash

if [[ $1 == "test" ]]; then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WGOALS OGOALS
do
  if [[ $YEAR != "year" ]]; then
    # --- Insert WINNER if not exists ---
    WIN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER';")
    if [[ -z $WIN_ID ]]; then
      $PSQL "INSERT INTO teams(name) VALUES('$WINNER');"
      WIN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER';")
    fi

    # --- Insert OPPONENT if not exists ---
    OP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT';")
    if [[ -z $OP_ID ]]; then
      $PSQL "INSERT INTO teams(name) VALUES('$OPPONENT');"
      OP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT';")
    fi

    # --- Insert GAME row ---
    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
           VALUES($YEAR, '$ROUND', $WIN_ID, $OP_ID, $WGOALS, $OGOALS);"
  fi
done
