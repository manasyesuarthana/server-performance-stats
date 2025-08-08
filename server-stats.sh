#!/bin/bash

# 1. CPU usage
# Idea: CPU Load = Total Percentage - Idle Percentage
IDLE_CPU=`top -bn 1 | grep %Cpu | awk -F',' '{print $4}' | awk -F' ' '{printf "%.1f", $1}'`
USED_CPU=$(echo "100.0 - $IDLE_CPU" | bc)

# 2. Memory usage
# Idea: use the free command and get $3 and $4 which are used and free memory respectively
USED_MEMORY=$( free -h | tail -1 | awk -F' ' '{print $3}' )
FREE_MEMORY=$( free -h | tail -1 | awk -F' ' '{print $4}' )

# 3. Total disk usage
# Idea: use df -h --total, grep total which displays total disk usage, and use awk to get $3 and $4 which are used and free respectively.
USED_DISK=$( df -h --total | grep total | awk -F' ' '{print $3}' )
AVAIL_DISK=$( df -h --total | grep total | awk -F' ' '{print $4}' )

# 4. Top 5 CPU-Heavy Processes
# Idea: use ps aux, sort by cpu, and get the top 5
TOP_5_CPU=$( ps aux | sort -k 3 -r | head -6 | awk -F' ' '{ print $11 }' | grep -v COMMAND )

# 5. Top 5 Memory-Heavy Processes
# Idea: use ps aux, sort by mem, get top 5
TOP_5_MEM=$( ps aux | sort -k 4 -r | head -6 | awk -F' ' '{ print $11 }' | grep -v COMMAND )

#6. Stretch: OS Version
# Idea: cat etc/os-release and extract the OS and version
OS_INFO=$( cat /etc/os-release | grep PRETTY_NAME | awk -F'=' '{ print $2 }' )
#7. Stretch: System uptime
UPTIME=$( uptime -p )

#8. Stretch: Load average
# Idea: use uptime and extract load average
LOAD_AVG=$( uptime | grep "load average" | awk -F', ' '{ print $3, $4, $5 }' )

echo "#######################################################################"
echo "#####                   Server Stats Checker                      #####"
echo "#######################################################################"
echo
sleep 1
echo "WELCOME to the Server Stats Checker tool. Let us diagnose your server."
echo "Checking Stats..."
echo
echo " ==========  Below are performance status of this server  ============="
echo
echo "****** 1. Total CPU Load **********"
echo "--> Load: $USED_CPU%"
echo
echo "****** 2. Total Memory Usage ******"
echo "--> Used Memory: $USED_MEMORY "
echo "--> Free Memory: $FREE_MEMORY "
echo
echo "****** 3. Total Disk Usage ********"
echo "--> Used Disk: $USED_DISK "
echo "--> Free Disk: $AVAIL_DISK "
echo
echo "****** 4. Top 5 Processes with highest CPU Usage ******"
for cpu_process in $TOP_5_CPU
do
    echo $cpu_process
done
echo
echo "****** 5. Top 5 Processes with highest Memory Usage ******"
for mem_process in $TOP_5_MEM
do
    echo $mem_process
done
echo
echo "****** 6. OS Version ******"
echo "--> $OS_INFO "
echo
echo "****** 7. System Uptime ******"
echo "--> $UPTIME "
echo
echo "****** 8. Load Average ******"
echo "--> $LOAD_AVG "
echo
sleep 1
echo "#######################################################################"
echo "#####                 DONE! Enjoy the Server!                    ######"
echo "#######################################################################"
echo