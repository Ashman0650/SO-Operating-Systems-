#!/bin/bash

# Get assignment grade and weight using Feature 3
read_assessment || return 1
assignmentGrade=$grade

# Check if the current grade is valid
if [ "$currentGrade" -ge 0 ] && [ "$currentGrade" -le 100 ]; then

   # Check if the assignment grade is valid
   if [ "$assignmentGrade" -ge 0 ] && [ "$assignmentGrade" -le 100 ]; then

      # Check if the assignment weight is valid
      if [ "$weight" -ge 0 ] && [ "$weight" -le 100 ]; then

         # Calculate the weight of the remaining coursework
         remainWeight=$((100 - weight))

         # Calculate the student's final grade
         finalGrade=$(( (currentGrade * remainWeight + assignmentGrade * weight) / 100))

         # Display the calculated final grade
         echo "Final Grade: $finalGrade%"

         # Check whether the student passed or failed
         if [ "$finalGrade" -ge 50 ]; then
            echo "Status: Pass"
         else
            echo "Status: Fail"
         fi

      else
         echo "Invalid assignment weight."
      fi
   else
      echo "Invalid assignment grade."
   fi
else
   echo "Invalid current grade."
fi