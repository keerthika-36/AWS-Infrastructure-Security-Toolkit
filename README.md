# AWS Infrastructure Security & Compliance Toolkit

## Project Overview

The AWS Infrastructure Security & Compliance Toolkit is a Bash-based application designed to automate basic security auditing of AWS infrastructure.

It performs security checks on AWS services such as IAM, EC2, and S3 using AWS CLI commands. It also evaluates predefined compliance rules and generates individual and consolidated audit reports.

## Objectives

- Automate basic AWS infrastructure security audits.
- Identify potential security misconfigurations.
- Perform compliance checks using predefined rules.
- Generate structured security audit reports.
- Reduce manual auditing effort.

## Features

### 1. IAM Security Audit
- Lists IAM users.
- Checks IAM password policy.
- Checks root account MFA status.

### 2. EC2 Infrastructure Audit
- Lists running EC2 instances.
- Checks public IP information.
- Checks EBS volume encryption.

### 3. S3 Security Audit
- Lists S3 buckets.
- Checks bucket encryption.
- Checks public access settings.

### 4. Compliance Checker
- Evaluates predefined security rules.
- Identifies PASS and WARNING conditions.
- Generates compliance results.

### 5. Report Generator
- Generates individual audit reports.
- Combines audit results into a consolidated report.
- Saves reports in the reports directory.

## Technologies Used

- Kali Linux
- Bash Shell Scripting
- AWS CLI
- Amazon Web Services (IAM, EC2, S3)
- Git and GitHub
- jq

## Project Structure

```text
AWSInfrastructureSecurityToolkit/
│
├── main.sh
├── config.sh
├── utils.sh
├── test_utils.sh
│
├── modules/
│   ├── iam_audit.sh
│   ├── ec2_audit.sh
│   ├── s3_audit.sh
│   ├── compliance_checker.sh
│   └── report_generator.sh
│
├── reports/
├── logs/
├── screenshots/
│
├── README.md
└── .gitignore
```

## Installation and Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/keerthika-36/AWS-Infrastructure-Security-Toolkit.git
```

### Step 2: Navigate to the Project Directory

```bash
cd AWS-Infrastructure-Security-Toolkit
```

### Step 3: Install Required Tools

On Kali Linux:

```bash
sudo apt update
sudo apt install awscli jq curl tree -y
```

### Step 4: Set Script Permissions

```bash
chmod +x main.sh modules/*.sh
```

### Step 5: Configure AWS CLI

```bash
aws configure
```

Enter your AWS Access Key ID, Secret Access Key, default region (for example, `ap-south-1`) and output format (`json`).

Use an IAM identity with the permissions required by the audit modules. Never upload AWS credentials to GitHub.

### Step 6: Verify AWS Connection

```bash
aws sts get-caller-identity
```

## How to Execute

Run the application:

```bash
bash main.sh
```

Select an option from the menu:

1. IAM Security Audit
2. EC2 Infrastructure Audit
3. S3 Security Audit
4. Compliance Checker
5. Generate Report
6. Run Complete Audit
7. Exit

Select option 6 to execute the complete audit workflow.

## Output

The toolkit generates audit results in the `reports/` directory:

- `iam_result.txt`
- `ec2_result.txt`
- `s3_result.txt`
- `compliance_result.txt`
- `audit_report.txt`

The consolidated report contains the results of the individual audits and compliance checks.

## Limitations

- Performs basic security checks based on predefined rules.
- Requires valid AWS credentials and appropriate IAM permissions.
- Does not automatically fix detected security issues.
- Does not replace a full AWS security assessment.

