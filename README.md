# PCI DSS Compliance Automation

CloudFormation-based automation for configuring Service Control Policies and Config Rules to meet PCI DSS compliance requirements in AWS.

## Components

- **Service Control Policies**: Preventive controls at organization level
- **Config Rules**: Detective controls for compliance monitoring
- **Automation Scripts**: Deployment and management utilities

## PCI DSS Requirements Covered

- Network security (Req 1)
- Data encryption (Req 3, 4)
- Access control (Req 7, 8)
- Monitoring and logging (Req 10)
- Vulnerability management (Req 6, 11)

## Deployment

```bash
# Deploy Config Rules
aws cloudformation deploy --template-file templates/config-rules.yaml --stack-name pci-config-rules

# Deploy SCPs (requires Organizations management account)
aws cloudformation deploy --template-file templates/scp-policies.yaml --stack-name pci-scp-policies
```