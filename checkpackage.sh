#!/bin/bash

read -p "Enter package name : " package_name

if dpkg -s $package_name >/dev/null >> 1 ; then 
	echo "$package_name already installed"
else
	echo "Package doesn't exits starting the installment ... # "
	sudo apt install $package_name
	echo " $package_name installed successfully !"
fi



