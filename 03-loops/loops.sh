#!/bin/bash

<< Disclamer 
This is a  script that can take multiple inputs and create multiple users 
wisely.
Disclamer


# For Loop: 

for  i in { 1 .. 5 }
do 
read -p " Enter the user name: " username
sudo useradd -m $username
echo "$username added successfully"
done 


