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

fi

GET_USER_INFO="$($PSQL "SELECT name,  MAX(score), COUNT(score) FROM users FULL JOIN games USING(user_id) WHERE name = '$USER_NAME' GROUP BY (name)")"
echo "$GET_USER_INFO"