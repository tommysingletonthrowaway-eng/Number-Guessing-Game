#!/bin/bash

# Generate a random number between 1 and 100
target=$((RANDOM % 100 + 1))
attempts=0

echo "I've picked a number between 1 and 100. Can you guess it? TYPE 'EXIT' TO QUIT"

while true; do
    read -p "Enter your guess: " guess

    if [[ "$guess" == "EXIT" ]]; then
        echo "Exiting the game"
        exit 0
    fi

    # Check if input is a number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "❌ Please enter a valid number."
        continue
    fi

    # Convert guess to integer
    guess=$((guess))
    ((attempts++))

    if (( guess < target )); then
        echo "🔻 Too low! Try again."
    elif (( guess > target )); then
        echo "🔺 Too high! Try again."
    else
        echo "Correct! The number was $target."
        echo "You guessed it in $attempts attempts."
        break
    fi
done
