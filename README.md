# Server Performance Stats
A simple Bash script to display basic server performance statistics.
This script is built as part of the [Roadmap.sh](https://roadmap.sh/projects/server-stats) **Server Stats** project.

## Features

- Total CPU usage
- Total memory usage (Free vs Used + percentage)
- Total disk usage (Free vs Used + percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage


## Get started

1. Clone the repository:
   ```bash
   git clone https://github.com/Hemenuelbindi/server-stats.git
   ```

2. Make the script executable:
   ```bash
   chmod +x server-stats.sh
   ```

3. Run the script:
   ```bash
   ./server-stats.sh
   ```


# Example Output
```bash
./server-stats.sh
========================================
Server Performance Stats
========================================
========================================
Total CPU Usage
========================================
CPU Usage: 1%
========================================
Total Memory Usage (Free vs Used)
========================================
Used:  1150MB / 15847MB (7%)
Free:  10960MB
========================================
Total Disk Usage (Free vs Used)
========================================
Used:  12G / 922G (2%)
Free:  910G
========================================
Top 5 Processes by CPU Usage
========================================
PID      COMMAND              %CPU
-------- -------------------- ------
19928    squid                1.7
1862     named                1.6
9        rcu_sched            0.3
2390     wazuh-agentd         0.3
879      NetworkManager       0.2
========================================
Top 5 Processes by Memory Usage
========================================
PID      COMMAND              %MEM
-------- -------------------- ------
1862     named                2.4
19928    squid                0.9
2997     wazuh-logcollec      0.4
3182     wazuh-modulesd       0.3
621      systemd-journal      0.2
```
