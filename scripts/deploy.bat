@echo off
REM PCI DSS Compliance Automation Deployment Script for Windows

setlocal enabledelayedexpansion

set REGION=%AWS_REGION%
if "%REGION%"=="" set REGION=us-east-1

set CONFIG_STACK_NAME=pci-dss-config-rules
set SCP_STACK_NAME=pci-dss-scp-policies

echo Deploying PCI DSS Compliance Automation...
echo Region: %REGION%

REM Deploy Config Rules
echo Deploying Config Rules...
for /f "tokens=*" %%i in ('aws sts get-caller-identity --query Account --output text') do set ACCOUNT_ID=%%i

aws cloudformation deploy ^
    --template-file templates\config-rules.yaml ^
    --stack-name %CONFIG_STACK_NAME% ^
    --capabilities CAPABILITY_IAM ^
    --region %REGION% ^
    --parameter-overrides ConfigBucketName=pci-config-%ACCOUNT_ID%-%REGION%

if %errorlevel% neq 0 (
    echo Config Rules deployment failed!
    exit /b 1
)

echo Config Rules deployed successfully!

REM Deploy SCPs if organization parameters are provided
if not "%ORGANIZATION_ID%"=="" if not "%TARGET_OU_IDS%"=="" (
    echo Deploying Service Control Policies...
    aws cloudformation deploy ^
        --template-file templates\scp-policies.yaml ^
        --stack-name %SCP_STACK_NAME% ^
        --region %REGION% ^
        --parameter-overrides OrganizationId=%ORGANIZATION_ID% TargetOUIds="%TARGET_OU_IDS%"
    
    if !errorlevel! neq 0 (
        echo Service Control Policies deployment failed!
        exit /b 1
    )
    
    echo Service Control Policies deployed successfully!
) else (
    echo Skipping SCP deployment - ORGANIZATION_ID and TARGET_OU_IDS not provided
)

echo Deployment completed!
echo Check AWS Config console for compliance status

pause