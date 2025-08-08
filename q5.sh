#!/usr/bin/env bash
set -e
set -u
set -o pipefail

# Color Code
txt_color=$(tput setaf 1)
txt_reset=$(tput sgr0)
menu_color=$( tput setaf 5)

# Display the menu 
echo -e "${menu_color}
	1. View to-do list
	2. Add the task
	3. Remove the task${txt_reset}"

sleep 1

# Check if file exists already
if [[ -e /root/bash_assignment/todo.txt ]]
then
:
else
touch /root/bash_assignment/todo.txt
fi

read -p "Enter the action that you want to perform like 1 or 2 :" choice
case $choice in
1) cat /root/bash_assignment/todo.txt ;;

2) read -p "Enter the action you want to add in todo list :" add_todo
   echo ${add_todo} >> /root/bash_assignment/todo.txt ;;

3) read -p "Enter the action you want to delete from todo list :" remove_todo
   sed -i "/${remove_todo}/d" /root/bash_assignment/todo.txt ;;

*) echo "${txt_color}Enter the valid choice from the menu${txt_reset}"
   exit 1 ;;
esac

