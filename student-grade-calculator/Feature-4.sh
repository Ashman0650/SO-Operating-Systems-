#!/bin/bash

echo "Final Grade Calculations"

echo "Enter current grade (0-100):"
read currentGrade

echo "Enter assignment grade (0-100):"
read assignmentGrade

echo "Enter assignment weight (0-100):"
read weight 


if ["$currentGrade" -ge 0] && ["$currentGrade" -le 100]; then
   if ["$assignmentGrade" -ge 0] && ["$assignmentGrade" -le 100]; then
      if ["$weight" -ge 0] && ["$weight" -le 100]; then


            remainWeight=$((100 - weight))

        finalGrade=$(( (currentGrade * remainingWeight + assignmentGrade * weight) / 100))
      
    echo "Final Grade: "$finalGrade%"

    else 
      echo "Invalid assignment weight."
  fi
else
   echo "Invalid assignment grade."
  fi
else 
   echo "Invalid current grade."
fi