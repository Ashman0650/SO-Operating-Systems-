
#!/bin/bash

while true
do
    echo "================================"
    echo "    STUDENT GRADE CALCULATOR"
    echo "================================"
    echo "1. Enter Student Information"
    echo "2. Calculate Target Grade"
    echo "3. Calculate Maximum Grade"
    echo "4. Check Academic Standing"
    echo "5. Save Student Record"
    echo "6. View Student Records"
    echo "7. Exit"
    echo

    read -p "Enter your choice: " choice

    case $choice in
        1) echo "Student Information" ;;
        2) echo "Target Grade Calculator" ;;
        3) echo "Maximum Grade Calculator" ;;
        4) echo "Academic Standing" ;;
        5) echo "Save Student Record" ;;
        6) echo "View Student Records" ;;
        7) echo "Exiting program..."
           exit 0 ;;
        *) echo "Invalid choice. Try again." ;;
    esac

    echo
done
