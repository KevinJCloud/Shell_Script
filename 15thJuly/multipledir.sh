#!/bin/bash

read -p "How many directories " num

for (( i=1 ; i<=3 ; i++))

do 
	mkdir "dir${i}"

	echo "dir${i} is crated"

done
