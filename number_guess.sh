#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

RANDOM_NUM=$(( RANDOM%1000+1 ))
echo "Enter your username:"
read USER_NAME
NAME_CHECK_RESULT="$($PSQL "SELECT name FROM users WHERE name = '$USER_NAME' ")"
if [[ -z $NAME_CHECK_RESULT ]]
then
  echo "Welcome, $USER_NAME! It looks like this is your first time here."
  ADD_NEW_USER_RESULT=$($PSQL "INSERT INTO users(name) VALUES ('$USER_NAME')") 
else
  GET_USER_INFO="$($PSQL "SELECT users.user_id , name, COUNT(tries), COALESCE(MIN(tries), 0) FROM users FULL JOIN games ON users.user_id = games.user_id WHERE name = '$USER_NAME' GROUP BY (name, users.user_id)")"
  echo "$GET_USER_INFO" | while IFS='|' read USER_ID NAME NUM_GAMES BEST_PLAYED
  do
    echo "Welcome back, $NAME! You have played $NUM_GAMES games, and your best game took $BEST_PLAYED guesses."
  done
fi


echo "Guess the secret number between 1 and 1000:"
echo $USER_ID
read USER_GUESS
TRIES_COUNT=1

until [[ $USER_GUESS == $RANDOM_NUM ]]
do
  if [[ $USER_GUESS =~ ^[0-9]+$ ]]
  then
    if (( $USER_GUESS > $RANDOM_NUM ))
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
    read USER_GUESS
    TRIES_COUNT=$(( $TRIES_COUNT + 1 ))
  else
    echo "That is not an integer, guess again:"
    read USER_GUESS
  fi
done
 GET_USER_INFO="$($PSQL "SELECT users.user_id , name, COUNT(tries), COALESCE(MIN(tries), 0) FROM users FULL JOIN games ON users.user_id = games.user_id WHERE name = '$USER_NAME' GROUP BY (name, users.user_id)")"
echo "$GET_USER_INFO" | while IFS='|' read USER_ID_W NAME_W NUM_GAMES_W BEST_PLAYED_W
do
  INSERT_RESULT="$($PSQL "INSERT INTO games(user_id, tries) VALUES($USER_ID_W , $TRIES_COUNT)")"
  echo "You guessed it in $TRIES_COUNT tries. The secret number was $RANDOM_NUM. Nice job!"
done
