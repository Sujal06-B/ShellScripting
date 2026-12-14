#!/bin/bash

<< 'script'
1. It gives the output in rows and columns
2. It is a programming language itself
script


awk '{print $1,$7}' logs.txt | head -5

echo " #####" 
awk 'NR<=5 {print $1,$3}' logs.txt
echo "####"
awk 'NR>=5 && NR<=8 {print $1,$7}' logs.txt
echo "###"
awk '$1=="2026-12-09" {print $1,$7}' logs.txt
echo "###"
awk '$1>="2026-12-09" && $5<="22"' logs.txt | wc -l
echo "###"
awk '/WARN/ && $1=="2026-12-09" {print $1,$2,$4}' logs.txt
