
#!/bin/bash

# Saving and Viewing Student Records

# File used to store student records
records_file="$(dirname "${BASH_SOURCE[0]}")/grades.txt"

# Save student information
save_record()
{
    echo "===== Save Student Record ====="

    # Check whether valid student information exists
    if ! validate_name "$studentName" ||
       ! validate_id "$studentID" ||
       ! validate_grade "$currentGrade"
    then
        echo "Error: Please enter student information first."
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
    echo "Student Name: $studentName"
    echo "Student ID: $studentID"
    echo "Current Grade: $currentGrade%"
    echo "Status: $status"

    # Save information into the text file
    if echo "Name: $studentName | ID: $studentID | Grade: $currentGrade% | Status: $status" >> "$records_file"
    then
        echo "Student record saved successfully."
    else
        echo "Error: Unable to save student record."
        return 1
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
