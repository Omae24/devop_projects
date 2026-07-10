#!bin bash

LOG_DIR = "/home/$USER/logs"
BACKUP_DIR = "home/$USER/backup"

TIMESTAMP = $(date + "%Y -%m- %d")

cd $LOG_DIR || exit 1

# copy active log to backup folder

echo "Taking a backup snapshot of app.log...."
cp app.log  app.log.$TIMESTAMP

#emptying the active log file
#this keeps the file open for the running application
echo"Emptying the active log file...."
> app.log

#Compress and zip the backup file
echo " compresssing the backup into an archive "

tar -czf $BACKUP_DIT/app.log.$TIMESTAMP.tar.gz app.log.$TIMESTAMP

rm app.log.$TIMESTAMP

echo "success! log backup completed"
