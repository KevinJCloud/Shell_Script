#!/bin/bash

read -p "Enter the number for mulipliucation" num

for i in {1..10} 
do

	echo "${i} x ${num} = $((i * num))"

done
