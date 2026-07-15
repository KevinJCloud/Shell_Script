#!/bin/bash

read -p "type the file need to check" file

if [ -f ${file} ]; then
	echo " file exist"

else
	echo " file doesn't exist"

fi
