#!/usr/bin/env bash
set -e
set -u
set -o pipefail
suffix=$(date +'%Y-%m-%d')

# Color Codes
txt_color=$(tput setaf 2)
err_color=$(tput setaf 1)
txt_reset=$(tput sgr0)


# Taking the input
read -p "Enter the directory you want to compress :" dir

read -p "Are you sure you want to continue y/n :" choice

	case $choice in
	y) if [[ -d $dir ]]
	   then
		cd ${dir}
		tar -cvzf $(basename ${dir})_${suffix}.tar.gz ${dir} &>/dev/null || true
		echo "${txt_color} Directory has been compressed successfully with name $(basename ${dir})_${suffix}.tar.gz ${txt_reset}"
	   else
		echo "${err_color} Please enter the directory that exists ${txt_reset}"
		exit 1
	   fi ;;

	n) exit  ;;
	esac

