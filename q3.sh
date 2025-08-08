#!/usr/bin/env bash
set -u
set -o pipefail
suffix=$(date +'%m-%d')

# Checking whether user_list.txt exists or not

if [[ -s /tmp/user_list.txt ]]
then

# Reading username from file
for i in $(cat /tmp/user_list.txt)
do
id ${i} &>/dev/null

	if [[ $? -eq 0 ]]
		then
			echo "User with user_name ${i} already exists"
			exit 1

	else
		useradd ${i}
		echo "${i}:${i}.${suffix}" | chpasswd
		echo "The username is ${i} and password is ${i}.${suffix}" >> /tmp/credentials.txt 
	fi
done

else
	echo "Add username in the file user_list.txt and try again"
	exit 1
fi

# To distinguish user account created in a day 
echo >> /tmp/credentials.txt
date >> /tmp/credentials.txt
echo "############################################################" >> /tmp/credentials.txt

# Dont want to load the CPU by checking already Created account
cat /dev/null > /tmp/user_list.txt

