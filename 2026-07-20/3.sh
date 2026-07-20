#!/bin/bash

#chek if a service is running or not

read -p "Enter the service that need to check" service

if systemctl is-active --quiet ${service}; then
	echo "${service} is running"

else
	echo "${service} is not running"
	echo "staring the service"
	
	if systemctl start ${service}; then
		echo "${service} started successfully"
		systemctl enable ${service}
	
	else
		echo "${service} failed to start"

	fi

fi


