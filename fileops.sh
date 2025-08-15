#!/bin/bash 
while true
do
  echo "File Operation menu"
  echo "1) Create a file"
  echo "2) Delete a file"
  echo "3) Rename a file" 
  echo "4) Display contents of a file "
  echo "5) Exit"
  echo "Choose an Option"
  read choice
  
  if [ "$choice" -eq 5 ]; then
    echo "Goodbye! 👋"
    break
  fi
  
  if [ "$choice" -eq 1 ]; then 
    echo "Filename: "
    read file
    touch $file
  fi
  
  if [ "$choice" -eq 2 ]; then
    echo "Enter the filename with extension you want to delete:"
    read deleteFile
    rm $deleteFile
  fi 
  
  
  if [ "$choice" -eq 3 ]; then 
    echo "Enter the old file name you want to change:"
    read old
    echo "Enter the new name for that file:"
    read new
    mv $old $new
  fi
  
  if [ "$choice" -eq 4 ]; then 
    echo "Enter the file name for which you want to display contents:"
    read contents 
    cat $contents
  fi 
done