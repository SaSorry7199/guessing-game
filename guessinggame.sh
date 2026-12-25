#!/usr/bin/env bash
# File: guessinggame.sh

count_files() {
  find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

guessing_game() {
  local target
  local guess
  target=$(count_files)

  echo "How many files are in the current directory?"

  while true; do
    read -r -p "Enter your guess: " guess

    if [[ ! $guess =~ ^[0-9]+$ ]]; then
      echo "Please enter a valid non-negative integer."
    elif [[ $guess -lt $target ]]; then
      echo "Your guess is too low. Please try again."
    elif [[ $guess -gt $target ]]; then
      echo "Your guess is too high. Please try again."
    else
      echo "Congratulations! You guessed the correct number of files ($target)."
      break
    fi
  done
}

guessing_game
