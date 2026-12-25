#!/bin/bash

#################################################
# AWS Infrastructure Security & Compliance Toolkit
#################################################

# Load Configuration
source config.sh

# Load Utility Functions
source utils.sh

#########################################
# Main Menu Function
#########################################

show_menu() {

    clear

    print_header

    echo "1. IAM Security Audit"
    echo "2. EC2 Infrastructure Audit"
    echo "3. S3 Security Audit"
    echo "4. Compliance Checker"
    echo "5. Generate Report"
    echo "6. Run Complete Audit"
    echo "7. Exit"

    echo
    read -p "Enter your choice: " choice

    case $choice in

        1)
            bash modules/iam_audit.sh
            ;;

        2)
            bash modules/ec2_audit.sh
            ;;

        3)
            bash modules/s3_audit.sh
            ;;

        4)
            bash modules/compliance_checker.sh
            ;;

        5)
            bash modules/report_generator.sh
            ;;

        6)

            bash modules/iam_audit.sh
            bash modules/ec2_audit.sh
            bash modules/s3_audit.sh
            bash modules/compliance_checker.sh
            bash modules/report_generator.sh
            ;;

        7)

            clear

            echo "=========================================="
            echo "   Thank You for Using"
            echo " AWS Infrastructure Security &"
            echo "    Compliance Toolkit"
            echo "=========================================="
            echo
            print_success "Project Execution Completed Successfully."
            echo

            exit 0
            ;;   
        *)

            print_error "Invalid Choice."
            ;;
    esac

    echo
    read -p "Press Enter to Continue..."
    show_menu
}

#########################################
# Check AWS Connection
#########################################

check_aws_connection

#########################################
# Start Toolkit
#########################################

show_menu
