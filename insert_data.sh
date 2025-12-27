#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat ./games.csv | while IFS=, read YEAR ROUND WINNER OPPONENT WGOALS OGOALS
do
  if [[ $YEAR == 'year' ]]
  then
    continue
  fi
  # echo "$YEAR $ROUND $WINNER $OPPONENT $WGOALS $OGOALS"
  INSERT_RESULT=$($PSQL "insert into teams(name) values('$WINNER');")
  INSERT_RESULT=$($PSQL "insert into teams(name) values('$OPPONENT');")
done

cat ./games.csv | while IFS=, read YEAR ROUND WINNER OPPONENT WGOALS OGOALS
do
  if [[ $YEAR == 'year' ]]
  then
    continue
  fi
  # echo "$YEAR $ROUND $WINNER $OPPONENT $WGOALS $OGOALS"
  WINNER_ID=$($PSQL "select team_id from teams where name='$WINNER';")
  OPPONENT_ID=$($PSQL "select team_id from teams where name='$OPPONENT';")
  # echo -e "$WINNER_ID $WINNER --- $OPPONENT_ID $OPPONENT"
  INSERT_RESULT=$($PSQL "insert into games(year, round, winner_id,opponent_id,winner_goals,opponent_goals) values($YEAR,'$ROUND', $WINNER_ID, $OPPONENT_ID,$WGOALS,$OGOALS);")
done