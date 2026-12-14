#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/feature-5.sh"
source "$(dirname "${BASH_SOURCE[0]}")/feature-6.sh"
source "$(dirname "${BASH_SOURCE[0]}")/feature-3.sh"

# Center text
center() {
    local text="$1"
    local cols=$(tput cols)
    local position=$(( (cols - ${#text}) / 2 ))
    tput cuf "$position"
    echo "$text"
}

# Center input prompts
center_prompt() {
    local text="$1"
    local cols=$(tput cols)
    local position=$(( (cols - ${#text}) / 2 ))
    tput cuf "$position"
}

# Initialize student information
studentName="Not entered"
studentID="Not entered"
currentGrade="Not entered"

while true
do
    clear
    center "================================"
    center "STUDENT GRADE CALCULATOR"
    center "================================"
    center "1. Enter Student Information"
    center "2. Calculate Target Grade"
    center "3. Calculate Final Grade"
    center "4. Save Student Record"
    center "5. View Student Records"
    center "6. Clear Student Information"
    center "7. Exit"
    echo

    center "+--------------------------------------+"
    center "CURRENT STUDENT INFORMATION"
    center "+--------------------------------------+"
    center "Name: $studentName"
    center "ID: $studentID"
    center "Grade: $currentGrade"
    center "+--------------------------------------+"
    echo

    center_prompt "Enter your choice: "
    read -p "Enter your choice: " choice

    # Validate menu selection
    if ! validate_menu "$choice"
    then
        center "Error: Invalid menu selection."
        center_prompt "Press Enter to continue"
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
                center "No student information to clear."
            else
                studentName="Not entered"
                studentID="Not entered"
                currentGrade="Not entered"

                center "Student information cleared successfully."
            fi
            ;;

        7)
            center "Exiting program..."
            exit 0
            ;;

        *) center "Invalid choice. Try again." ;;

    esac

    echo
    center_prompt "Press Enter to return to menu..."
    read -p "Press Enter to return to menu..."
done