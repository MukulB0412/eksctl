#!/bin/bash

echo "Enter your age:"
read age

if [ $age -lt 13 ]; then
  echo "You are a child."
elif [ $age -lt 20 ]; then
  echo "You are a teenager."
else
  echo "You are an adult."
fi

