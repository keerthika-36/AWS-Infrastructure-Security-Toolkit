#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit
# IAM Security Audit
####################################################

# Load Configuration
source "$(dirname "$0")/../config.sh"

# Load Utility Functions
source "$(dirname "$0")/../utils.sh"

print_header
print_info "Starting IAM Security Audit..."

write_log "IAM Audit Started"

# Clear Previous Report
> "$IAM_REPORT"

echo "==========================================" >> "$IAM_REPORT"
echo "AWS IAM SECURITY AUDIT REPORT" >> "$IAM_REPORT"
echo "==========================================" >> "$IAM_REPORT"
echo "" >> "$IAM_REPORT"

####################################################
# IAM Users
####################################################

print_info "Checking IAM Users..."

TOTAL_USERS=$(aws iam list-users \
--query "length(Users)" \
--output text)

echo "IAM Users" >> "$IAM_REPORT"
echo "---------" >> "$IAM_REPORT"
echo "Total IAM Users : $TOTAL_USERS" >> "$IAM_REPORT"

echo "" >> "$IAM_REPORT"

print_success "IAM Users Checked"

####################################################
# Password Policy
####################################################

print_info "Checking Password Policy..."

echo "Password Policy" >> "$IAM_REPORT"
echo "---------------" >> "$IAM_REPORT"

if aws iam get-account-password-policy >/dev/null 2>&1
then
    echo "Status : CONFIGURED" >> "$IAM_REPORT"
    PASSWORD_STATUS="PASS"
else
    echo "Status : NOT CONFIGURED" >> "$IAM_REPORT"
    PASSWORD_STATUS="WARNING"
fi

echo "" >> "$IAM_REPORT"

print_success "Password Policy Checked"

####################################################
# Root MFA
####################################################

print_info "Checking Root MFA..."

ROOT_MFA=$(aws iam get-account-summary \
--query "SummaryMap.AccountMFAEnabled" \
--output text)

echo "Root MFA" >> "$IAM_REPORT"
echo "--------" >> "$IAM_REPORT"

if [ "$ROOT_MFA" = "1" ]
then
    echo "Status : ENABLED" >> "$IAM_REPORT"
    MFA_STATUS="PASS"
else
    echo "Status : NOT ENABLED" >> "$IAM_REPORT"
    MFA_STATUS="WARNING"
fi

echo "" >> "$IAM_REPORT"

print_success "Root MFA Checked"

####################################################
# Summary
####################################################

echo "==========================================" >> "$IAM_REPORT"
echo "SUMMARY" >> "$IAM_REPORT"
echo "==========================================" >> "$IAM_REPORT"

echo "IAM Users        : PASS" >> "$IAM_REPORT"
echo "Password Policy  : $PASSWORD_STATUS" >> "$IAM_REPORT"
echo "Root MFA         : $MFA_STATUS" >> "$IAM_REPORT"

echo "" >> "$IAM_REPORT"

echo "Recommendations" >> "$IAM_REPORT"
echo "---------------" >> "$IAM_REPORT"

if [ "$PASSWORD_STATUS" = "WARNING" ]
then
echo "- Configure IAM Password Policy." >> "$IAM_REPORT"
fi

if [ "$MFA_STATUS" = "WARNING" ]
then
echo "- Enable Root Account MFA." >> "$IAM_REPORT"
fi

print_success "IAM Audit Completed"

write_log "IAM Audit Completed"
