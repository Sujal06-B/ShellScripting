#!/bin/bash

<<usage
1. Create functions for system information
	-RAM
	-Storage used
	-Top Processes
usage


check_memory(){
	free -h|awk 'NR=2 {print $7}'
}

check_storage(){
	df -h | awk 'NR==2 {print $4}'
}

check_most_memory_consuming_processes(){
	ps aux --sort=%mem | awk 'NR==2 {print $1,$2,$4}'
}

show_details(){
	echo "====== System Details ======"
	echo " Available Memory"
	check_memory
	echo "Available Storage"
	check_storage
	echo "Most Memory Consuming Processes"
	check_most_memory_consuming_processes

}

show_details
