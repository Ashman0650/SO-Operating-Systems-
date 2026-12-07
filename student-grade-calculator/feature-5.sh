
#!/bin/bash

#Error Handling and Input Validation

# Validate a grade between 0 and 100
validate_grade()
{
    if [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]] &&
       awk -v n="$1" 'BEGIN {exit !(n >= 0 && n <= 100)}'
    then
        return 0
    else
        return 1
    fi
}

# Ask the user for a valid grade
read_grade()
{
    while true
    do
        read -r -p "Enter grade: " grade || return 1

        if validate_grade "$grade"
        then
            return 0
        else
            echo "Error: Enter a valid grade between 0 and 100."
        fi
    done
}


# Validate name
validate_name()
{
    if [[ "$1" =~ ^[A-Za-z]+([ ][A-Za-z]+)*$ ]]
    then
        return 0
    else
        return 1
    fi
}

# Ask the user for a valid student name
read_name()
{
    while true
    do
        read -r -p "Enter name: " studentName || return 1

        if validate_name "$studentName"
        then
            return 0
        else
            echo "Error: Enter a valid name."
        fi

    done
}


# Validate student ID
validate_id()
{
    if [[ "$1" =~ ^N[0-9]{8}$ ]]
    then
        return 0
    else
        return 1
    fi
}

# Ask the user for a valid student ID
read_id()
{
    while true
    do
        read -r -p "Enter student ID: " studentID || return 1

        if validate_id "$studentID"
        then
            return 0
        else
            echo "Error: Student ID must start with N followed by 8 digits."
        fi
    done
}


# Validate assessment weight
validate_weight()
{
    if validate_grade "$1" &&
       awk -v n="$1" 'BEGIN {exit !(n > 0)}'
    then
        return 0
    else
        return 1
    fi
}

# Ask the user for a valid assessment weight
read_weight()
{
    while true
    do
        read -r -p "Enter assessment weight: " weight || return 1

        if validate_weight "$weight"
        then
            return 0
        else
            echo "Error: Weight must be greater than 0 and at most 100."
        fi
    done
}


# Validate menu selection
validate_menu()
{
    if [[ "$1" =~ ^[1-8]$ ]]
    then
        return 0
    else
        return 1
    fi
}
