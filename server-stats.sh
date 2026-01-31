#!/bin/bash

# ===== ANSI Colors =====
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
RESET="\033[0m"

# ===== Header =====
print_message() {
    echo -e "${BLUE}========================================${RESET}"
    echo -e "${YELLOW}$1${RESET}"
    echo -e "${BLUE}========================================${RESET}"
}

# ===== Color by Integer Usage =====
color_by_usage() {
    value=$1

    if [ "$value" -lt 50 ]; then
        echo -e "${GREEN}${value}%${RESET}"
    elif [ "$value" -lt 80 ]; then
        echo -e "${YELLOW}${value}%${RESET}"
    else
        echo -e "${RED}${value}%${RESET}"
    fi
    }

# ===== CPU Usage (top only) =====
print_cpu_usage() {
    print_message "Total CPU Usage"

    # Extract idle percentage from top
    idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)

    # Usage = 100 - idle
    usage=$((100 - idle))

    echo -e "CPU Usage: $(color_by_usage $usage)"
}

# ===== Memory Usage =====
print_memory_usage() {
    print_message "Total Memory Usage (Free vs Used)"

    # Get total and used memory in MB
    read total used free <<< $(free -m | awk '/Mem:/ {print $2, $3, $4}')

    percent=$((used * 100 / total))

    echo -e "Used:  ${used}MB / ${total}MB ($(color_by_usage $percent))"
    echo -e "Free:  ${free}MB"

    # Warning if >80%
    if [ "$percent" -gt 80 ]; then
        echo -e "${RED}WARNING: Memory usage is above 80%!${RESET}"
    fi
}

# ===== Disk Usage =====
print_disk_usage() {
    print_message "Total Disk Usage (Free vs Used)"

    read total used free percent <<< $(df -h / | awk 'NR==2 {print $2, $3, $4, $5}')

    echo -e "Used:  ${used} / ${total} (${percent})"
    echo -e "Free:  ${free}"
}

# ===== Top 5 CPU Processes =====
print_top_cpu_processes() {
    print_message "Top 5 Processes by CPU Usage"

    printf "%-8s %-20s %-10s\n" "PID" "COMMAND" "%CPU"
    printf "%-8s %-20s %-10s\n" "--------" "--------------------" "------"

    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 | tail -n 5 | \
    awk '{printf "%-8s %-20s %-10s\n", $1, $2, $3}'
}

# ===== Top 5 Memory Processes =====
print_top_memory_processes() {
    print_message "Top 5 Processes by Memory Usage"

    printf "%-8s %-20s %-10s\n" "PID" "COMMAND" "%MEM"
    printf "%-8s %-20s %-10s\n" "--------" "--------------------" "------"

    ps -eo pid,comm,%mem --sort=-%mem | head -n 6 | tail -n 5 | \
    awk '{printf "%-8s %-20s %-10s\n", $1, $2, $3}'
}

# ===== MAIN =====
main() {
    print_message "Server Performance Stats"

    print_cpu_usage
    print_memory_usage
    print_disk_usage
    print_top_cpu_processes
    print_top_memory_processes
}

main
