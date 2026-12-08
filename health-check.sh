#!/bin/bash

echo "Hello, DevOps Intern $1"

check_disk() {
DISK=$(df -h | awk 'NR==2 {print $4}' | tr -d '%')
echo "Available disk is, $DISK"
}
check_disk "$1"

check_memory() {
MEMORY=$(free -m | awk 'NR==2 {print $4}' | tr -d '%')
echo "Free memory is, $MEMORY"
}
 check_memory
