#!/bin/bash

########################
# Shell script to create a VPC and Subnet in AWS using AWS CLI
# - Create VPC
# - Create Subnet
# - Store VPC ID and Subnet ID in variables
# - Check if AWS CLI is installed and configured
########################

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null
then
    echo "AWS CLI is not installed. Please install it from https://aws.amazon.com/cli/ and configure it using 'aws configure'."
    exit 1
fi   

# Check if AWS CLI is configured
if ! aws sts get-caller-identity &> /dev/null
then
    echo "AWS CLI is not configured. Please configure it using 'aws configure'."
    exit 1
fi

echo "AWS CLI is installed and configured."

# Create VPC
VPC_ID=$(aws ec2 create-vpc --cidr-block "10.0.0.0/16" --query "Vpc.VpcId" --output text)

echo "VPC created with ID: $VPC_ID"

# Tag the VPC (optional)
aws ec2 create-tags --resources $VPC_ID --tags Key=Name,Value=MyVPC

# Create subnet inside the VPC
SUBNET_ID=$(aws ec2 create-subnet --vpc-id $VPC_ID --cidr-block "10.0.1.0/24" --query "Subnet.SubnetId" --output text)

echo "Subnet created with ID: $SUBNET_ID"

# Tag the Subnet (optional)
aws ec2 create-tags --resources $SUBNET_ID --tags Key=Name,Value=MySubnet

echo "VPC and Subnet creation completed successfully!"
echo "---------------------------------------------"
echo "VPC ID: $VPC_ID"
echo "Subnet ID: $SUBNET_ID"
