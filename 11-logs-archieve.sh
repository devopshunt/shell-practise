#!/bin/bash

##files archieve
##CPU Utilization if more threshold for 80% need to trigger email
##source-dir or dest-dir should not be empty
##days default to 14 they can override
##source-dir and dest-dir should exist
##find *.log file older than 14 days
##if found compress them and copy to dest-dir and del log files
##if not found notify files not found nothing to do

SOURCE_DIR=$1
DEST_DIR=$2
DAYS=$(3:-14)
if [ -z "$SOURCE_DIR" ] || [ -z "$DEST_DIR" ]; then
   echo "Either source directory or destination directory empty"
   echo "USAGE: $0 [source_dir] [dest_dir] [days:default 14]"
   exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
   echo "Source Directory: $SOURCE_DIR does not exist"
   exit 1
fi

if [ ! -d "$DEST_DIR" ]; then
   echo "Destination Directory: $DEST_DIR does not exist "
   exit 1
fi

FILES=$(find "$SOURCE_DIR" -type -f -name "*.log" -mtime +$DAYS )

if [ -z "$FILES" ]; then
   echo "Log files older than 14 days not found, nothing to do"
   exit 0
fi

##while IFS=read -r FILE
##do
## echo $FILE
## done <<< "$FILES"

TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
ARCHEIVE_FILE="$DEST_DIR/logs-archeiv-$TIMESTAMP.tar.gz"

tar -czvf $ARCHEIVE_FILE $FILES

if [ $? -eq 0 ]; then
   echo "ARchieval is success, deleting the files"
   while IFS=read -r FILE
   do
         rm -f $FILE
         echo "Deleted file: $FILE"
   done <<< "$FILES"
else
   echo "ERROR: Archeival is failed"
   exit 1
fi           