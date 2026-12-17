#!/bin/bash


USERID=$(id -u)

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

LOG_FOLDER="/var/log/roboshop"
SCRIPT_NAME=$(echo $0 | cut -d "." -f1)
LOG_FILE="${LOG_FOLDER}/${SCRIPT_NAME}.log"

mkdir -p $LOG_FOLDER

if [ $USERID -ne 0 ] 
then 
    echo -e "$R ERROR:: $N Please run the script with root user" | tee -a $LOG_FILE
    exit 1
else
    echo -e "$G Script runned with root user $N ... HAPPY SCRIPTING" | tee -a $LOG_FILE
fi 

# When ever we call a function we should pass the arguments in the below scenario...
VALIDATE(){
    if [ $1 -eq 0 ] #Here $1 is the 1st argument of the validate function where the function is calling. Similarly $2 is second argument.
    then
        echo -e "$2 is... $G Success $N" | tee -a $LOG_FILE
    else
        echo -e "$2 is... $R Failed $N" | tee -a $LOG_FILE
        exit 1
    fi
}