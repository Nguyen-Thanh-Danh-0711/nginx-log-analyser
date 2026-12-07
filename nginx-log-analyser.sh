#!/bin/bash

if [ $# -eq 0 ]; then
	echo "Error: Please provide a log file"
	exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File does not exist"
    exit 1
fi

if [ ! -r "$LOG_FILE" ]; then
    echo "Error: File is not readable"
    exit 1
fi

echo "Top 5 IP addresses with the most requests"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
echo

echo "------------------------------"
echo "Top 5 most requested paths"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
echo

echo "------------------------------"
echo "Top 5 response status codes"
awk '$9 ~ /^[1-5][0-9]{2}$/ {print $9}' "$LOG_FILE" |
sort | uniq -c | sort -nr | head -n 5
echo

echo "------------------------------"
echo "Top 5 user agents"
awk -F '"' '{print $6}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
