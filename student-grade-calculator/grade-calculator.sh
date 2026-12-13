#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/feature-5.sh"
source "$(dirname "${BASH_SOURCE[0]}")/feature-6.sh"
source "$(dirname "${BASH_SOURCE[0]}")/feature-3.sh"

# Initialize student information
studentName="Not entered"
studentID="Not entered"
currentGrade="Not entered"

while true
do
    clear
    echo "================================"
    echo "    STUDENT GRADE CALCULATOR"
    echo "================================"
    echo "1. Enter Student Information"
    echo "2. Calculate Target Grade"
    echo "3. Calculate Final Grade"
    echo "4. Save Student Record"
    echo "5. View Student Records"
    echo "6. Clear Student Information"
    echo "7. Exit"
    echo

    echo "+--------------------------------------+"
    echo "       CURRENT STUDENT INFORMATION"
    echo "+--------------------------------------+"
    echo " Name: $studentName"
    echo " ID: $studentID"
    echo " Grade: $currentGrade"
    echo "+--------------------------------------+"
    echo

    read -p "Enter your choice: " choice

    # Validate menu selection
    if ! validate_menu "$choice"
    then
        echo "Error: Invalid menu selection."
        read -p "Press Enter to continue"
        continue
    fi

    case $choice in

        # Use source to share student information between scripts
        1) source ./feature-1.sh ;;

        2) source ./feature-2.sh ;;

        3) source ./feature-4.sh ;;

        4) save_record ;;

        5) view_records ;;

        6)
            if [[ "$studentName" == "Not entered" ]]
            then
                echo "No student information to clear."
            else
                studentName="Not entered"
                studentID="Not entered"
                currentGrade="Not entered"

                echo "Student information cleared successfully."
            fi
            ;;

        7)
            echo "Exiting program..."
            exit 0
            ;;

        *) echo "Invalid choice. Try again." ;;

    esac

    echo
    read -p "Press Enter to return to menu..."
done