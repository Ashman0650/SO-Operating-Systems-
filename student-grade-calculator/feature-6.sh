#Data Saving

#!/bin/bash

# Feature 6 - Saving and Viewing Student Records

# File used to store student records
records_file="$(dirname "${BASH_SOURCE[0]}")/grades.txt"

# Save student information
save_record()
{
    echo "===== Save Student Record ====="

    while true
    do
        read -r -p "Enter student name: " name || return 1

        if [[ -n "$name" ]]
        then
            break
        else
            echo "Error: Name cannot be empty."
        fi
    done

    read_grade || return 1

    # Determine pass or fail status
    if awk -v n="$grade" 'BEGIN {exit !(n >= 50)}'
    then
        status="Pass"
    else
        status="Fail"
    fi

    # Save information into the text file
    if echo "Name: $name | Grade: $grade% | Status: $status" >> "$records_file"
    then
        echo "Student record saved successfully."
    else
        echo "Error: Unable to save student record."
    fi
}

# Display saved student records
view_records()
{
    echo "===== Saved Student Records ====="

    if [[ -s "$records_file" ]]
    then
        cat "$records_file"
    else
        echo "No student records found."
    fi
}
