#!/bin/bash

echo "Enter username:"
read user

if [ "$user" == "admin" ]; then
  echo "Welcome, admin user!"
else
  echo "Access denied for $user"
fi

