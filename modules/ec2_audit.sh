#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit
# EC2 Infrastructure Audit
####################################################

# Load Configuration
source "$(dirname "$0")/../config.sh"

# Load Utility Functions
source "$(dirname "$0")/../utils.sh"

print_header
print_info "Starting EC2 Infrastructure Audit..."

write_log "EC2 Audit Started"

# Clear Previous Report
> "$EC2_REPORT"

echo "==========================================" >> "$EC2_REPORT"
echo "AWS EC2 INFRASTRUCTURE AUDIT REPORT" >> "$EC2_REPORT"
echo "==========================================" >> "$EC2_REPORT"
echo "" >> "$EC2_REPORT"

####################################################
# Running Instances
####################################################

print_info "Checking Running Instances..."

RUNNING=$(aws ec2 describe-instances \
--filters Name=instance-state-name,Values=running \
--query "length(Reservations[].Instances[])" \
--output text)

echo "Running Instances" >> "$EC2_REPORT"
echo "-----------------" >> "$EC2_REPORT"
echo "Count : $RUNNING" >> "$EC2_REPORT"

echo "" >> "$EC2_REPORT"

print_success "Running Instance Check Completed"

####################################################
# Public IP Audit
####################################################

print_info "Checking Public IP..."

PUBLIC_IP=$(aws ec2 describe-instances \
--query "Reservations[].Instances[?PublicIpAddress!=null].PublicIpAddress" \
--output text)

echo "Public IP" >> "$EC2_REPORT"
echo "---------" >> "$EC2_REPORT"

if [ -z "$PUBLIC_IP" ]; then

    echo "No Public IP Found." >> "$EC2_REPORT"
    PUBLIC_STATUS="PASS"

else

    echo "$PUBLIC_IP" >> "$EC2_REPORT"
    PUBLIC_STATUS="WARNING"

fi

echo "" >> "$EC2_REPORT"

print_success "Public IP Check Completed"

####################################################
# EBS Encryption
####################################################

print_info "Checking EBS Encryption..."

ENCRYPTED=$(aws ec2 describe-volumes \
--query "Volumes[*].Encrypted" \
--output text)

echo "EBS Encryption" >> "$EC2_REPORT"
echo "--------------" >> "$EC2_REPORT"

if echo "$ENCRYPTED" | grep -q "False"; then

    echo "Status : NOT ENCRYPTED" >> "$EC2_REPORT"
    EBS_STATUS="WARNING"

else

    echo "Status : ENCRYPTED" >> "$EC2_REPORT"
    EBS_STATUS="PASS"

fi

echo "" >> "$EC2_REPORT"

print_success "EBS Encryption Check Completed"

####################################################
# Summary
####################################################

echo "==========================================" >> "$EC2_REPORT"
echo "SUMMARY" >> "$EC2_REPORT"
echo "==========================================" >> "$EC2_REPORT"

echo "Running Instances : PASS" >> "$EC2_REPORT"
echo "Public IP         : $PUBLIC_STATUS" >> "$EC2_REPORT"
echo "EBS Encryption    : $EBS_STATUS" >> "$EC2_REPORT"

echo "" >> "$EC2_REPORT"

echo "Recommendations" >> "$EC2_REPORT"
echo "---------------" >> "$EC2_REPORT"

if [ "$PUBLIC_STATUS" = "WARNING" ]; then
echo "- Remove unnecessary Public IP addresses." >> "$EC2_REPORT"
fi

if [ "$EBS_STATUS" = "WARNING" ]; then
echo "- Enable EBS Encryption." >> "$EC2_REPORT"
fi

print_success "EC2 Audit Completed"

write_log "EC2 Audit Completed"
