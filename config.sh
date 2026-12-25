#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit Configuration
####################################################

# Toolkit Information
TOOLKIT_NAME="AWS Infrastructure Security & Compliance Toolkit"
VERSION="1.0"

# AWS Configuration
AWS_REGION="ap-south-1"

# Project Directory
PROJECT_DIR=$(pwd)

# Folder Paths
MODULE_DIR="$PROJECT_DIR/modules"
REPORT_DIR="$PROJECT_DIR/reports"
LOG_DIR="$PROJECT_DIR/logs"
DOC_DIR="$PROJECT_DIR/docs"

# Report Files
IAM_REPORT="$REPORT_DIR/iam_result.txt"
EC2_REPORT="$REPORT_DIR/ec2_result.txt"
S3_REPORT="$REPORT_DIR/s3_result.txt"
COMPLIANCE_REPORT="$REPORT_DIR/compliance_result.txt"
FINAL_REPORT="$REPORT_DIR/audit_report.txt"

# Log File
LOG_FILE="$LOG_DIR/toolkit.log"
