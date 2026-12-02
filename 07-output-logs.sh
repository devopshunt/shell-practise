#!/bin/bash

#######INSTALL package through Shell Script###########
##User should have root access or run using sudo#######
###If root allowed install otherwise exit with proper reason###
###Install the Package####
####Check the exit status if 0 consider or show as success####
####If not 0 show as failure#####

USERID=$(id -u)
LOGS_DIR=/home/ec2-user/shell-logs
LOGS_FILE="$LOGS_DIR/$0.log"  #### point to path /home/ec2-user/shell-logs/07-install-outputlogs.sh.log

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
        echo "Installing MYSQL is ....FAILED"
        exit 1
    else
        echo "Installing MYSQL is ...SUCCESS"
    fi
}

###Echo "Continue check package Installed"
dnf list installed mysql &>> $LOGS_FILE

if [ $? -eq 0 ] ; then
    echo "MYSQL is already installed ....SKIPPING"
else
    echo "Installing MYSQL"
    dnf install msql -y &>> $LOGS_FILE
    VALIDATE MySQL $?    
fi               