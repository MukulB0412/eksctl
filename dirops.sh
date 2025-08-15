#!/bin/bash
while true
do
  echo "📁 Directory Operation Menu"
  echo "1) Create a directory"
  echo "2) Delete a directory"
  echo "3) Rename a directory"
  echo "4) List directory contents"
  echo "5) Exit"
  echo -n "Choose an option: "
  read choice

  case $choice in
    1)
      echo "Enter directory name to create:"
      read dir
      mkdir "$dir"
      echo "✅ Directory created"
      ;;
    2)
      echo "Enter directory name to delete:"
      read dir
      rmdir "$dir"
      echo "🗑️ Directory deleted (only if empty)"
      ;;
    3)
      echo "Enter old directory name:"
      read old
      echo "Enter new directory name:"
      read new
      mv "$old" "$new"
      echo "✏️ Renamed successfully"
      ;;
    4)
      echo "Enter directory name to list:"
      read dir
      ls "$dir"
      ;;
    5)
      echo "👋 Exiting. Goodbye!"
      break
      ;;
    *)
      echo "❌ Invalid choice"
      ;;
  esac
done

