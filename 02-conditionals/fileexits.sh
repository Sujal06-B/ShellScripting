#!/bin/bash

read -p "Enter file name : " file

if [ -f "$file" ]; then
	echo "file exits"
else 
	echo "file doesn't exits"
fi 


