#!/bin/bash

# Verify script is run as root
if [[ $UID -ne 0 ]]; then
    echo "Impossible to complete: you are not superuser."
    exit 1
fi

# Enter username
read -p "Enter username: " USERNAME

# Enter full name
read -p "Enter full name: " COMMENT

# Enter password (hidden)
read -s -p "Enter initial password: " PASSWD
echo

# Create new user
useradd -m -c "$COMMENT" "$USERNAME"

# Verify account creation
if [[ $? -ne 0 ]]; then
    echo "Account was not able to be created."
    exit 1
fi

# Set password
echo "$USERNAME:$PASSWD" | chpasswd
if [[ $? -ne 0 ]]
then
    echo "Account not created "
    exit 1
fi
#force password change on first login
chage -d 0 "$USERNAME"

# Display account information
HOSTNAME=$(hostname)

echo "Account successfully created:"
echo "Username : $USERNAME"
echo "Password : $PASSWD"
echo "Host     : $HOSTNAME"

exit 0
    

