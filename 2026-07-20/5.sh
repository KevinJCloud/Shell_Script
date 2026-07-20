#!/bin/bash

#installing the packages

USERID=$(id -u)

TIMESTAMP=$(date +%F-%H-%M-%S)

SCRIPTNAME=$(echo $0 | cut -d "." -f1)

LOGFILE=/tmp/${SCRIPTNAME}-${TIMESTAMP}.log

R="\e[31m"
G="\e[32m"
N="\e[0m"
Y="\e[33m"

echo "script start at ${TIMESTAMP}"


VALIDATE(){
        if [ $1 -ne 0 ]; then
		echo -e " $2..$R FAILURE $N"
		exit 2
        else
		echo -e "$2...$G SUCCESS $N"

	fi

}

if [ ${USERID} -ne 0 ]; then
	echo "please run the script with root access"
	exit 1

else
	echo " you are super user"
	apt update

fi

apt install apache2 -y &>> ${LOGFILE}

VALIDATE $? "installing apache2"

apt install nginx -y &>> ${LOGFILE}

VALIDATE $? "installling nginx"


apt install hruihri -y &>> ${LOGFILE}

VALIDATE $? "installing hruihri"


