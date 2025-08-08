#/usr/bin/env bash
set -e
set -u
set -o pipefail

# Creating a backup directory in localadmin home
mkdir -p /home/localadmin/backup

# Checking for the file in the current directory ending in .txt
find . -name "*.txt" -type f -exec cp {} /home/localadmin/backup \;

# Adding date and time extension to file
cd /home/localadmin/backup
for i in $(ls . | grep -F .txt)
do
mv ${i} ${i}_$(date '+%Y-%m-%d_%H-%M-%S')
done
