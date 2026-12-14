#!/bin/bash

clear

tput cup 2 25; echo "Student Information"

# echo "Enter student name:"
# read studentName
# changed to implent validation for name
tput cup 4 25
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

clear

tput cup 2 25; echo "Student Information"
tput cup 4 25; echo "Student Name: $studentName"
tput cup 5 25; echo "Student ID: $studentID"
tput cup 6 25; echo "Current Grade: $currentGrade%"