#!/usr/bin/env bash
set -e
set -u
set -o pipefail

touch /root/bash_assignment/install_log
pkg="/root/bash_assignment/packages.txt"
path="/root/bash_assignment/install_log"

# Check if file exists and its non empty
if [[ -s ${pkg} ]]
then

source /etc/os-release

	case ${ID} in
	ubuntu) for i in $(cat ${pkg})
		do
		sudo apt install ${i} -y  &>/dev/null
		if [[ $? -eq 0 ]]
			then
				echo "${i} has been installed" >> ${path}
				echo >> ${path}
		else
				echo "Problem installing ${i}" >> ${path}
				echo >> ${path}
		fi
		done ;;

	rhel) for i in $(cat ${pkg})
                do
                sudo dnf install ${i} -y &>/dev/null
                if [[ $? -eq 0 ]]
                        then
                                echo "${i} has been installed" >> ${path}
                                echo >> ${path}
                else
                                echo "Problem installing ${i}" >> ${path}
                                echo >> ${path}
                fi
                done ;;
	esac

else
echo "Create a file packages.txt"
exit 1
fi

