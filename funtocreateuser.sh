#!/bin/bash

# Creating user using the functions : 

<<usage 
1.Take user anme as input 
2.take passwd as input 
3. create the user 
usage

Create_user() { 
read -p "Enter username :  " username
read -p "Enter password :  " password


sudo useradd -m $username -p $password


# Check user is already exists or not:

if id="$username" &>/dev/null; then
	echo "the user $username exists"
	exit1
else 
	echo "ther user $username does not exist"
fi

echo "user $username added successfully "


}

Create_user

