#!/usr/bin/env bash
set -e
set -u
set -o pipefail
date_time=$(date +'%Y-%m-%d_%H-%M-%S')

# CPU diagnostic
current_avg_value=$(mpstat 2 3 | sed '1d;2d;3d' | awk '{print $NF}' | tail -n 1)

# Memory diagnostic
available_mem=$( sar -rh | awk '{print $5}' | tail -n 1)
percentage_mem=$(echo ${available_mem%%%})


# Loop to check the condition
if [[ "${current_avg_value}" < "20" ]]
then
	echo -e "################### Start of Report #############################
	${date_time}
	'CPU usage ${current_avg_value} is more then threshold'

	######################### End of Report ############################" >> /root/system_health.log


elif [[ "${percentage_mem}" > "35" ]]
	then
	echo -e "################### Start of Report #############################
	${date_time}
	'Memory usage is increasing please add more ram'

	######################### End of Report ############################" >> /root/system_health.log
fi
echo >> /root/system_health.log
