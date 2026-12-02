#!/bin/bash

# Gather system information and save to a file
echo "System Information:" 
echo "-------------------" 
echo "Hostname: $(hostname)" 
echo "OS: $(uname -a)" 
echo "Memory: $(free -h)" 
echo "Disk Space: $(df -h)" 
echo "System info saved to $output_file."