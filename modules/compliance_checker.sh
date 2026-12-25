#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit
# Compliance Checker
####################################################

# Load Configuration
source "$(dirname "$0")/../config.sh"

# Load Utility Functions
source "$(dirname "$0")/../utils.sh"

print_header
print_info "Starting Compliance Check..."

write_log "Compliance Checker Started"

# Clear Previous Report
> "$COMPLIANCE_REPORT"

echo "==========================================" >> "$COMPLIANCE_REPORT"
echo "AWS COMPLIANCE REPORT" >> "$COMPLIANCE_REPORT"
echo "==========================================" >> "$COMPLIANCE_REPORT"
echo "" >> "$COMPLIANCE_REPORT"

####################################################
# IAM Compliance
####################################################

print_info "Checking IAM Compliance..."

if grep -q "WARNING" "$IAM_REPORT"
then
    IAM_STATUS="WARNING"
else
    IAM_STATUS="PASS"
fi

echo "IAM Audit : $IAM_STATUS" >> "$COMPLIANCE_REPORT"

####################################################
# EC2 Compliance
####################################################

print_info "Checking EC2 Compliance..."

if grep -q "WARNING" "$EC2_REPORT"
then
    EC2_STATUS="WARNING"
else
    EC2_STATUS="PASS"
fi

echo "EC2 Audit : $EC2_STATUS" >> "$COMPLIANCE_REPORT"

####################################################
# S3 Compliance
####################################################

print_info "Checking S3 Compliance..."

if grep -q "WARNING" "$S3_REPORT"
then
    S3_STATUS="WARNING"
else
    S3_STATUS="PASS"
fi

echo "S3 Audit : $S3_STATUS" >> "$COMPLIANCE_REPORT"

echo "" >> "$COMPLIANCE_REPORT"

####################################################
# Overall Compliance
####################################################

echo "==========================================" >> "$COMPLIANCE_REPORT"
echo "OVERALL COMPLIANCE STATUS" >> "$COMPLIANCE_REPORT"
echo "==========================================" >> "$COMPLIANCE_REPORT"

if [[ "$IAM_STATUS" == "PASS" && "$EC2_STATUS" == "PASS" && "$S3_STATUS" == "PASS" ]]
then
    OVERALL="PASS"
else
    OVERALL="WARNING"
fi

echo "Overall Status : $OVERALL" >> "$COMPLIANCE_REPORT"

echo "" >> "$COMPLIANCE_REPORT"

echo "Compliance Check Completed." >> "$COMPLIANCE_REPORT"

print_success "Compliance Check Completed"

write_log "Compliance Check Completed"o

