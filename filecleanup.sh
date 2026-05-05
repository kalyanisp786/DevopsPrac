#################################################
#Step 1: Get input (directory + days)
#Step 2: Validate directory exists
#Step 3: Find old files
#Step 4: Loop through each file
#Step 5: Log file name
#Step 6: Delete file
#Step 7: Print completion message
################################################

!#/bin/bash

# e- stop the script if any command fail u- stop script if any variable not declared o- stop if anything faile in pipeline
set -euo pipefail

DIR =${1:-/tmp}
Days=${2:-30}
Logfile="cleanup.log"

echo "File cleanup starting from $DIR (files older than $Days days)"

# Check if directory exists

if [! -d "$DIR"] then 
  echo "Directory desnot exist" >&2
  exit 1
fi

#Find old files

find $DIR -type f -mtime +$Days | while read -r file
do
   echo" Deleting :"$file" | tee -a "$Logfile"
   rm -r "$file"
done

echo "Cleanup completed. Log saved in $LOGFILE"
