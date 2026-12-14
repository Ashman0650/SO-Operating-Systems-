#!/bin/bash

# Saving and Viewing Student Records

# File used to store student records
records_file="$(dirname "${BASH_SOURCE[0]}")/grades.txt"

# Save student information
save_record()
{
    clear

    tput cup 2 25; echo "===== Save Student Record ====="

    # Check whether valid student information exists
    if ! validate_name "$studentName" ||
       ! validate_id "$studentID" ||
       ! validate_grade "$currentGrade"
    then
        tput cup 4 25; echo "Error: Please enter student information first."
        return 1
    fi

    # Determine pass or fail status
    if awk -v n="$currentGrade" 'BEGIN {exit !(n >= 50)}'
    then
        status="Pass"
    else
        status="Fail"
    fi

    # Display the information being saved
    tput cup 4 25; echo "Student Name: $studentName"
    tput cup 5 25; echo "Student ID: $studentID"
    tput cup 6 25; echo "Current Grade: $currentGrade%"
    tput cup 7 25; echo "Status: $status"

    # Save information into the text file
    if echo "Name: $studentName | ID: $studentID | Grade: $currentGrade% | Status: $status" >> "$records_file"
    then
        tput cup 9 25; echo "Student record saved successfully."
    else
        tput cup 9 25; echo "Error: Unable to save student record."
        return 1
    fi
}

# Display saved student records
view_records()
{
    clear

    tput cup 2 25; echo "===== Saved Student Records ====="

    if [[ -s "$records_file" ]]
    then
        tput cup 4 0
        cat "$records_file"
    else
        tput cup 4 25; echo "No student records found."
    fi
}