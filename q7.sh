#!/usr/bin/env bash
set -e
set -u
set -o pipefail

# User input
read -p "Enter the file name : " f_name
path=$(find / -name ${f_name} -type f | head -n 1)

# Check file
if [[ -e ${path} ]]
then
# Processing
total_word=$(wc -w ${path})
total_line=$(wc -l ${path})
total_char=$(wc -m ${path})

echo "The total words in file are ${total_word%%/*}"
echo "The total lines in file is ${total_line%%/*}"
echo "The total character in files are ${total_char%%/*}"

# longest word
long_word=$(tr ' ' '\n' < ${path} | awk '{print length, $0}' | sort -nr | head -1 | awk '{print $2}')
echo "The longest word in file is ${long_word}"

else
echo "File not exists"
exit 1
fi
