#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit
# Report Generator
####################################################

# Load Configuration
source "$(dirname "$0")/../config.sh"

# Load Utility Functions
source "$(dirname "$0")/../utils.sh"

print_header
print_info "Generating Final Audit Report..."

write_log "Report Generation Started"

# Clear Previous Report
> "$FINAL_REPORT"

echo "==========================================" >> "$FINAL_REPORT"
echo "AWS INFRASTRUCTURE SECURITY REPORT" >> "$FINAL_REPORT"
echo "==========================================" >> "$FINAL_REPORT"
echo "" >> "$FINAL_REPORT"

####################################################
# IAM Report
####################################################

echo "========== IAM SECURITY AUDIT ==========" >> "$FINAL_REPORT"

cat "$IAM_REPORT" >> "$FINAL_REPORT"

echo "" >> "$FINAL_REPORT"

####################################################
# EC2 Report
####################################################

echo "========== EC2 INFRASTRUCTURE AUDIT ==========" >> "$FINAL_REPORT"

cat "$EC2_REPORT" >> "$FINAL_REPORT"

echo "" >> "$FINAL_REPORT"

####################################################
# S3 Report
####################################################

echo "========== S3 SECURITY AUDIT ==========" >> "$FINAL_REPORT"

cat "$S3_REPORT" >> "$FINAL_REPORT"

echo "" >> "$FINAL_REPORT"

####################################################
# Compliance Report
####################################################

echo "========== COMPLIANCE REPORT ==========" >> "$FINAL_REPORT"

cat "$COMPLIANCE_REPORT" >> "$FINAL_REPORT"

echo "" >> "$FINAL_REPORT"

####################################################
# End
####################################################

echo "==========================================" >> "$FINAL_REPORT"
echo "Report Generated Successfully" >> "$FINAL_REPORT"
echo "==========================================" >> "$FINAL_REPORT"

print_success "Final Report Generated"

write_log "Final Report Generated"
echo
echo "=========================================="
echo "Audit Completed Successfully"
echo
echo "Final Report Saved:"
echo "reports/audit_report.txt"
echo
echo "Thank You"
echo "=========================================="
