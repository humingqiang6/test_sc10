#!/bin/bash

# Script to get processes and save to a file with random name

# Generate a random filename
random_name="processes_$(shuf -i 1-99999 -n 1).csv"

# Get the list of processes and save to file
ps aux | awk 'NR>1 {print $1","$2","$3","$4","$5","$6","$7","$8","$9","$10","$11}' > "$random_name"

echo "Process list saved to $random_name"