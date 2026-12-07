#!/bin/bash

echo "Student Information"

# echo "Enter student name:"
# read studentName
# changed to implent validation for name
read_name || return 1

# echo "Enter student ID:"
# read studentID
# changed to implent validation for Id
read_id || return 1

#echo "Enter current grade:"
#read currentGrade
#Changed by Bhuvnesh so it can validate grade using feature5

read_grade || return 1
currentGrade=$grade

echo "Student Name: $studentName" 
echo "Student ID: $studentID"
echo "Current Grade: $currentGrade%"