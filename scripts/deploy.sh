#!/bin/bash

# PCI DSS Compliance Automation Deployment Script

set -e

REGION=${AWS_REGION:-us-east-1}
CONFIG_STACK_NAME="pci-dss-config-rules"
SCP_STACK_NAME="pci-dss-scp-policies"

echo "Deploying PCI DSS Compliance Automation..."
echo "Region: $REGION"

# Deploy Config Rules
echo "Deploying Config Rules..."
aws cloudformation deploy \
    --template-file templates/config-rules.yaml \
    --stack-name $CONFIG_STACK_NAME \
    --capabilities CAPABILITY_IAM \
    --region $REGION \
    --parameter-overrides \
        ConfigBucketName="pci-config-$(aws sts get-caller-identity --query Account --output text)-$REGION"

echo "Config Rules deployed successfully!"

# Deploy SCPs (only if organization parameters are provided)
if [ ! -z "$ORGANIZATION_ID" ] && [ ! -z "$TARGET_OU_IDS" ]; then
    echo "Deploying Service Control Policies..."
    aws cloudformation deploy \
        --template-file templates/scp-policies.yaml \
        --stack-name $SCP_STACK_NAME \
        --region $REGION \
        --parameter-overrides \
            OrganizationId=$ORGANIZATION_ID \
            TargetOUIds="$TARGET_OU_IDS"
    
    echo "Service Control Policies deployed successfully!"
else
    echo "Skipping SCP deployment - ORGANIZATION_ID and TARGET_OU_IDS not provided"
fi

echo "Deployment completed!"
echo "Check AWS Config console for compliance status"