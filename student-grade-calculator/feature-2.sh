#!/bin/bash

clear

# Display the calculator title
tput cup 2 25; echo "Target Grade Calculator"

# Check if the student has entered a valid current grade
if ! validate_grade "$currentGrade"
then
    tput cup 4 25; echo "Error: Please enter student information first."
    return 1
fi

# Display the student's current grade
tput cup 4 25; echo "Current grade: $currentGrade%"

# Read and validate the remaining assessment weight
tput cup 6 25
read_weight || return 1

# Target grade validation
echo "Enter your desired final grade:"
read_grade || return 1

# Store the desired grade in targetGrade
targetGrade=$grade

# Original calculations
# let completedWeight=100-weight
# let requiredGrade="(targetGrade*100-currentGrade*completedWeight)/weight"

# Calculate how much of the course is already completed
# Using awk to support decimal numbers
completedWeight=$(awk -v w="$weight" 'BEGIN {print 100-w}')

# Calculate the grade needed to reach the target
# t = target grade
# g = current grade
# c = completed weight
# w = remaining weight
# Display the result with two decimal places
requiredGrade=$(awk -v t="$targetGrade" \
                    -v g="$currentGrade" \
                    -v c="$completedWeight" \
                    -v w="$weight" \
                    'BEGIN {printf "%.2f", (t*100-g*c)/w}')

clear

tput cup 2 25; echo "Target Grade Calculator"
tput cup 4 25; echo "Current grade: $currentGrade%"

# Check if the required grade is greater than 100%
if awk -v n="$requiredGrade" 'BEGIN {exit !(n > 100)}'
then
    tput cup 6 25; echo "Required grade to reach your target: $requiredGrade%"
    tput cup 7 25; echo "Your target grade is not achievable."

# Check if the student has already secured their target grade
elif awk -v n="$requiredGrade" 'BEGIN {exit !(n <= 0)}'
then
    tput cup 6 25; echo "Your target grade is already secured."
    tput cup 7 25; echo "Required grade on remaining assessment: 0%"

# Otherwise, display the grade needed on the remaining assessment
else
    tput cup 6 25; echo "Required grade to reach your target: $requiredGrade%"
fi