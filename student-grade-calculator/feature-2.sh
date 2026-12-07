
#!/bin/bash

echo "Target Grade Calculator"

# Prevent calculations without a valid grade
if ! validate_grade "$currentGrade"
then
    echo "Error: Please enter student information first."
    return 1
fi

echo "Current grade: $currentGrade%"

# Added for weight validation
read_weight || return 1

# Added by Bhuvnesh: Target grade validation

echo "Enter your desired final grade:"
read_grade || return 1
targetGrade=$grade

# Original calculations
# let completedWeight=100-weight
# let requiredGrade="(targetGrade*100-currentGrade*completedWeight)/weight"

# Modified to use awk to support decimal calculations
completedWeight=$(awk -v w="$weight" 'BEGIN {print 100-w}')

requiredGrade=$(awk -v t="$targetGrade" \
                    -v g="$currentGrade" \
                    -v c="$completedWeight" \
                    -v w="$weight" \
                    'BEGIN {printf "%.2f", (t*100-g*c)/w}')

# This will check whatever target grade is achieveable or not
if awk -v n="$requiredGrade" 'BEGIN {exit !(n > 100)}'
then
    echo "Required grade to reach your target: $requiredGrade%"
    echo "Your target grade is not achievable."

elif awk -v n="$requiredGrade" 'BEGIN {exit !(n <= 0)}'
then
    echo "Your target grade is already secured."
    echo "Required grade on remaining assessment: 0%"

else
    echo "Required grade to reach your target: $requiredGrade%"
fi
