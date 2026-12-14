#!/bin/bash

# Using arguments to install package


install_pkg(){

	echo "$1 is the main argument passed to the script"
	sudo apt install $1
}

install_pkg


