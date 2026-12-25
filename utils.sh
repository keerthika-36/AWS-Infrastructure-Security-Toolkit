#!/bin/bash

#############################################
# Colors
#############################################

GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
RESET="\e[0m"

#############################################
# Print Header
#############################################

print_header() {
    echo -e "${BLUE}"
    echo "=================================================="
    echo "     AWS Infrastructure Security Toolkit"
    echo "=================================================="
    echo -e "${RESET}"
}

#############################################
# Success Message
#############################################

print_success() {
    echo -e "${GREEN}[PASS] $1${RESET}"
}

#############################################
# Warning Message
#############################################

print_warning() {
    echo -e "${YELLOW}[WARNING] $1${RESET}"
}

#############################################
# Error Message
#############################################

print_error() {
    echo -e "${RED}[ERROR] $1${RESET}"
}

#############################################
# Information Message
#############################################

print_info() {
    echo -e "${CYAN}[INFO] $1${RESET}"
}

#############################################
# Write Log
#############################################

write_log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') : $1" >> "$LOG_FILE"
}

#############################################
# Check AWS Connection
#############################################

check_aws_connection() {

    aws sts get-caller-identity >/dev/null 2>&1

    if [ $? -eq 0 ]; then
        print_success "AWS Connection Successful"
        write_log "AWS Connection Successful"
    else
        print_error "AWS Connection Failed"
        write_log "AWS Connection Failed"
        exit 1
    fi
}
