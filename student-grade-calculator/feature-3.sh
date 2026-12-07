#!/bin/bash

echo "Grade and Weight Validation"


echo "Enter student grade (0-100):"
read grade 

if [[ "$grade" -ge 0 ]] && [ "$grade" -le 100 ]; then 
   echo "Grade is valid"
else 
   echo "Invalid grade. Enter a grade 0 and 100." 
fi

echo "Enter assignment weight"
read weight


if [ "$weight" -ge 0 ] && ["$weight" -le 100]; then
   echo "Weight is valid"
else 
   echo "Invalid weight. Enter a weight become 0 and 100"
fi
