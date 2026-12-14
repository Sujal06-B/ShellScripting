#!/bin/bash


set -e 
# I will stop the  erro script like exit 1 if erros occured

<<usage 
1. create a folder 
usage


mkdir josh || echo " The  directory already exists"

echo  "do production work" 

touch newfile.txt || echo "the file was not created " ; echo "demofile" > newfile.txt;


