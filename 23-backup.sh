#!/bin/bash

USERID=$(id -u)
LOGS_FOLDER="/var/log/shell-script"
LOGS_FILE="/var/log/shell-script/backup.log"
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"
SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14} # Default value is 14 days if not provided

if [ $USERID -ne 0 ]; then
    echo -e "$R You must be root to run this script."
    exit 1
fi

mkdir -p $LOGS_FOLDER

USAGE() {
    echo -e "$R USAGE :: sudo backup <SOURCE_DIR> <DEST_DIR> <DAYS>[default: 14 days] $N"
    exit 1
}

log(){
    echo -e "$(date '+%Y-%m-%d %H:%M:%S') :: $1" | tee -a $LOGS_FILE
}

if [ $# -lt 2 ]; then
    USAGE
fi

if [ ! -d $SOURCE_DIR ]; then
    echo -e "$R ERROR: Source directory does not exist."
    exit 1
fi

if [ ! -d $DEST_DIR ]; then
    echo -e "$R ERROR: Destination directory does not exist."
    exit 1
fi

#Find the files older than specified days and delete them

FILES=$(find $SOURCE_DIR -name "*.log" -type f -mtime +$DAYS)

log "Backup started"
log "source directory: $SOURCE_DIR"
log "destination directory: $DEST_DIR"
log "days: $DAYS"

if [ -z "$FILES" ]; then
    log "No files to archive....$Y Skipping $N"

else 
    #app-logs-$timestamp.zip
    log "files found to archive....$G Proceeding $N"
    TIMESTAMP=$(date '+%F_%H-%M-%S')    
    ZIP_FILE="$DEST_DIR/app-logs-$TIMESTAMP.tar.gz"
    echo "Archive_name : $ZIP_FILE_NAME"

fi

