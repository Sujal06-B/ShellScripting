#!/bin/bash

# Deleting user using the functions :

<<usage
1.Take user anme as input
2.take passwd as input
3.delete the user
usage

Delete_user() {
read -p "Enter username :  " username


sudo deluser --remove-home $username

}

Delete_user


