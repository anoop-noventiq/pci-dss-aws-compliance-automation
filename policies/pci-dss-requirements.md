# PCI DSS Requirements Mapping

## Requirement 1: Install and maintain a firewall configuration
- **SCP**: RestrictSecurityGroups - Prevents overly permissive security group rules
- **Config**: incoming-ssh-disabled - Monitors SSH access restrictions

## Requirement 3: Protect stored cardholder data
- **SCP**: DenyUnencryptedS3Buckets - Enforces S3 encryption
- **SCP**: DenyUnencryptedEBSVolumes - Enforces EBS encryption
- **Config**: s3-bucket-server-side-encryption-enabled - Monitors S3 encryption
- **Config**: rds-storage-encrypted - Monitors RDS encryption
- **Config**: ec2-ebs-encryption-by-default - Monitors EBS encryption

## Requirement 4: Encrypt transmission of cardholder data
- **Config**: cloudtrail-enabled - Ensures audit logging is encrypted

## Requirement 7: Restrict access to cardholder data by business need-to-know
- **SCP**: RequireMFAForSensitiveActions - Enforces MFA for critical operations
- **Config**: iam-password-policy - Monitors password complexity

## Requirement 8: Identify and authenticate access to system components
- **Config**: root-access-key-check - Monitors root account security
- **Config**: mfa-enabled-for-iam-console-access - Monitors MFA usage

## Requirement 10: Track and monitor all access to network resources
- **Config**: cloudtrail-enabled - Monitors audit trail configuration

## Requirement 11: Regularly test security systems and processes
- **All Config Rules**: Continuous compliance monitoring