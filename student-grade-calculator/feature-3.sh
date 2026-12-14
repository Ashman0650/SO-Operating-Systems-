#!/bin/bash

# Grade and Weight Validation

# Ask for a valid assessment grade and weight
read_assessment()
{
    read_grade || return 1
    read_weight || return 1
}

# Check if the total assessment weight equals to 100
validate_total_weight()
{
    if awk -v w="$1" 'BEGIN {exit !(w == 100)}'
    then
        return 0
    else
        tput cup 10 25; echo "Error: Total assessment weight must equal 100%."
        return 1
    fi
}