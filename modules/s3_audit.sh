#!/bin/bash

####################################################
# AWS Infrastructure Security Toolkit
# S3 Security Audit
####################################################

# Load Configuration
source "$(dirname "$0")/../config.sh"

# Load Utility Functions
source "$(dirname "$0")/../utils.sh"

print_header
print_info "Starting S3 Security Audit..."

write_log "S3 Audit Started"

# Clear Previous Report
> "$S3_REPORT"

echo "==========================================" >> "$S3_REPORT"
echo "AWS S3 SECURITY AUDIT REPORT" >> "$S3_REPORT"
echo "==========================================" >> "$S3_REPORT"
echo ""

####################################################
# Bucket List
####################################################

print_info "Checking S3 Buckets..."

BUCKETS=$(aws s3api list-buckets --query "Buckets[].Name" --output text)

echo "Bucket List" >> "$S3_REPORT"
echo "-----------" >> "$S3_REPORT"

if [ -z "$BUCKETS" ]
then
    echo "No Buckets Found." >> "$S3_REPORT"
else
    for BUCKET in $BUCKETS
    do
        echo "$BUCKET" >> "$S3_REPORT"
    done
fi

echo "" >> "$S3_REPORT"

print_success "Bucket List Collected"

####################################################
# Bucket Encryption
####################################################

print_info "Checking Bucket Encryption..."

echo "Bucket Encryption" >> "$S3_REPORT"
echo "-----------------" >> "$S3_REPORT"

if [ -z "$BUCKETS" ]
then

    echo "No Buckets Available." >> "$S3_REPORT"
    ENCRYPTION_STATUS="PASS"

else

    ENCRYPTION_STATUS="PASS"

    for BUCKET in $BUCKETS
    do

        if aws s3api get-bucket-encryption \
        --bucket "$BUCKET" >/dev/null 2>&1
        then

            echo "$BUCKET : ENABLED" >> "$S3_REPORT"

        else

            echo "$BUCKET : NOT ENABLED" >> "$S3_REPORT"
            ENCRYPTION_STATUS="WARNING"

        fi

    done

fi

echo "" >> "$S3_REPORT"

print_success "Bucket Encryption Checked"

####################################################
# Public Access Block
####################################################

print_info "Checking Public Access..."

echo "Public Access" >> "$S3_REPORT"
echo "-------------" >> "$S3_REPORT"

PUBLIC_STATUS="PASS"

if [ -z "$BUCKETS" ]
then

    echo "No Buckets Available." >> "$S3_REPORT"

else

    for BUCKET in $BUCKETS
    do

        if aws s3api get-public-access-block \
        --bucket "$BUCKET" >/dev/null 2>&1
        then

            echo "$BUCKET : BLOCKED" >> "$S3_REPORT"

        else

            echo "$BUCKET : NOT BLOCKED" >> "$S3_REPORT"
            PUBLIC_STATUS="WARNING"

        fi

    done

fi

echo "" >> "$S3_REPORT"

print_success "Public Access Checked"

####################################################
# Summary
####################################################

echo "==========================================" >> "$S3_REPORT"
echo "SUMMARY" >> "$S3_REPORT"
echo "==========================================" >> "$S3_REPORT"

echo "Bucket List        : PASS" >> "$S3_REPORT"
echo "Bucket Encryption  : $ENCRYPTION_STATUS" >> "$S3_REPORT"
echo "Public Access      : $PUBLIC_STATUS" >> "$S3_REPORT"

echo "" >> "$S3_REPORT"

echo "Recommendations" >> "$S3_REPORT"
echo "---------------" >> "$S3_REPORT"

if [ "$ENCRYPTION_STATUS" = "WARNING" ]
then
    echo "- Enable Bucket Encryption." >> "$S3_REPORT"
fi

if [ "$PUBLIC_STATUS" = "WARNING" ]
then
    echo "- Enable Public Access Block." >> "$S3_REPORT"
fi

print_success "S3 Audit Completed"

write_log "S3 Audit Completed"
