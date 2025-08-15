#!/bin/bash


delete_user() {
  echo -n "Enter the username to delete: "
  read user
  sudo userdel "$user" && echo "🗑️ User '$user' deleted."
}

change_password() {
  echo -n "Enter the username to change password for: "
  read user
  sudo passwd "$user"
}

list_users() {
  echo "👥 All system users:"
  cut -d: -f1 /etc/passwd
}

while true
do
  echo "📋 User Management Menu"
  echo "1) Add a user"
  echo "2) Delete a user"
  echo "3) Change user password"
  echo "4) List all users"
  echo "5) Exit"
  echo -n "Choose an option: "
  read choice

  case "$choice" in
    1)
      echo -n "Enter the username to add: "
      read user
      sudo useradd "$user" && echo "✅ User '$user' added.";;
    2)
      echo -n "Enter the username to delete: "
      read user
      sudo userdel "$user" && echo "🗑️ User '$user' deleted." ;;
    3) change_password ;;
    4) list_users ;;
    5) echo "👋 Exiting. Bye!" ; exit 0 ;;
    *) echo "❌ Invalid choice. Try again." ;;
  esac
done
