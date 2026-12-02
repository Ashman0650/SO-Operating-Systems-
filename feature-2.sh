#!/bin/bash

echo "Target Grade Calculator"

echo "Current grade: $currentGrade%"

echo "Enter the weight of the remaining assessment:"
read weight

echo "Enter your desired final grade:"
read targetGrade

let completedWeight=100-weight

let requiredGrade="(targetGrade*100-currentGrade*completedWeight)/weight"

echo "Required grade to reach your target: $requiredGrade%"