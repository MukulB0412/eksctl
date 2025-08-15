#!/bin/bash

# Infinite loop to keep the menu running
while true
do
  echo "----- Simple Calculator Menu -----"
  echo "1) Addition"
  echo "2) Subtraction"
  echo "3) Multiplication"
  echo "4) Division"
  echo "5) Exit"
  echo "Choose an option:"
  read choice

  # If user chooses to exit
  if [ "$choice" -eq 5 ]; then
    echo "Goodbye! 👋"
    break
  fi

  # Ask for two numbers
  echo "Enter first number:"
  read num1
  echo "Enter second number:"
  read num2

  # Validate both numbers (using regex)
  if ! [[ "$num1" =~ ^[0-9]+$ && "$num2" =~ ^[0-9]+$ ]]; then
    echo "❌ Invalid input. Please enter numbers only."
    continue
  fi

  # Perform the selected operation
  case $choice in
    1)
      result=$((num1 + num2))
      echo "✅ Result: $num1 + $num2 = $result"
      ;;
    2)
      result=$((num1 - num2))
      echo "✅ Result: $num1 - $num2 = $result"
      ;;
    3)
      result=$((num1 * num2))
      echo "✅ Result: $num1 * $num2 = $result"
      ;;
    4)
      # Check for division by zero
      if [ "$num2" -eq 0 ]; then
        echo "❌ Cannot divide by zero."
      else
        result=$((num1 / num2))
        echo "✅ Result: $num1 / $num2 = $result"
      fi
      ;;
    *)
      echo "❌ Invalid choice. Please try again."
      ;;
  esac

  echo # just an empty line for spacing
done

