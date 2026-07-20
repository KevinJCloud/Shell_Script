#!/bin/bash

#check if a file  exists or not

filename=$1

if [ -f "${filename}" ];then
	echo "file exists"
        exit 1
fi
