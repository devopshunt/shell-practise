#!/bin/bash

####Creating loops function for installing packages####
USERID=$(id -u)
LOGS_DIR=/var/log/shell-logs
LOGS_FILE="$LOGS_DIR/$0.log"  #### point to path /home/ec2-user/shell-logs/07-install-outputlogs.sh.log
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"


####Check if user has root access or not#####
if [ $USERID -ne 0 ] ; then
     echo "Please run the script with root access"
     exit 1
fi


###Using Functions not repeating code for multiple package installation###
###First arg ---> what are you trying to install
###Second arg ---> exit codes
VALIDATE(){
    if [ $? -ne 0 ] ; then
        echo -e "$TIMESTAMP [ERROR] Installing MYSQL is ....$R FAILED $N" 
        exit 1
    else
        echo -e "$TIMESTAMP [INFO] Installing MYSQL is ... $G SUCCESS $N"
    fi
}

###Echo "Continue check package Installed"
dnf list installed mysql &>> $LOGS_FILE

if [ $? -eq 0 ] ; then
    echo "MYSQL is already installed ....SKIPPING"
else
    echo "Installing MYSQL"
    dnf install mysql -y &>> $LOGS_FILE
    VALIDATE MySQL $?    
fi               

for package in $@
do 
    echo "Installing $package"
    dnf list installed $package &>> $LOGS_FILE
    if [ $? -ne 0 ] ; then
        dnf install $package -y &>> $LOGS_FILE
        VALIDATE "Installing $package" $?
    else
        echo "$package already installed...SKIPPING"
    fi        
done
