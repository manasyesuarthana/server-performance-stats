# Server Performance Stats Analyzer

A bash script to analyze basic server performance metrics, including:
- Total CPU Usage
- Total memory usage
- Total disk usage
- Top 5 processes by CPU Usage
- Top 5 processes by Memory Usage
- OS version
- System uptime
- Load Average 
 
This was done by executing basic system commands such as `ps`, `free`, `df`, `uptime`, and `top` combined with text manipulation tools such as `grep`, `awk`, `sort`, `head`, and `tail` to extract specific information. 

This project was a part of the DevOps Projects series from roadmap.sh. Specifically [Server Performance Stats](https://roadmap.sh/projects/server-stats)

## Getting Started
Follow these steps to run the script on your local machine. 

1. Clone the repository
```bash
git clone https://github.com/manasyesuarthana/server-performance-stats.git
```

2. Locate the script
```bash
cd server-performance-stats
ls
```

3. Allow users to execute the script
```bash
chmod 700 server-stats.sh
```

4. Run the Script
```bash
./server-stats.sh
```

## Example Output:
```
#######################################################################
#####                   Server Stats Checker                      #####
#######################################################################

WELCOME to the Server Stats Checker tool. Let us diagnose your server.
Checking Stats...

 ==========  Below are performance status of this server  =============

****** 1. Total CPU Load **********
--> Load: 0%

****** 2. Total Memory Usage ******
--> Used Memory: 0B
--> Free Memory: 2.0Gi

****** 3. Total Disk Usage ********
--> Used Disk: 403G
--> Free Disk: 1.3T

****** 4. Top 5 Processes with highest CPU Usage ******
/usr/bin/tor
/usr/bin/python3
/usr/lib/systemd/systemd-journald
/usr/libexec/wsl-pro-service
/sbin/init

****** 5. Top 5 Processes with highest Memory Usage ******
/usr/bin/tor
/usr/bin/python3
/usr/lib/systemd/systemd-journald
/usr/libexec/wsl-pro-service
/sbin/init

****** 6. OS Version ******
--> "Ubuntu 24.04.2 LTS"

****** 7. System Uptime ******
--> up 46 minutes

****** 8. Load Average ******
-->  load average: 0.08 0.02 0.01

#######################################################################
#####                 DONE! Enjoy the Server!                    ######
#######################################################################
```

<!-- My first DevOps Project. Lets go!!! -->
