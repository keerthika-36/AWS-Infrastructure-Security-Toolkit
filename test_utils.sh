#!/bin/bash

source config.sh
source utils.sh

print_header
print_info "Testing Utility Functions"
print_success "IAM Module Loaded"
print_warning "Public EC2 Instance Found"
print_error "MFA Not Enabled"

write_log "Utility Functions Tested"

check_aws_connection
