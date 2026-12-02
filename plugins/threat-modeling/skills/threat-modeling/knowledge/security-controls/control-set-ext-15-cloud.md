<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 16: Cloud Security (CLOUD)

**Domain**: CLOUD - Cloud Service Security
**Version**: 1.0
**Last Updated**: 2025-12-30

---

## Overview

Cloud service security control set, applicable to AWS/Azure/GCP/Alibaba Cloud and other cloud platforms. Loaded on demand when the following trigger conditions are detected:
- terraform/*.tf
- AWS SDK calls (boto3, aws-sdk)
- Azure SDK calls (azure-*)
- GCP SDK calls (google-cloud-*)
- serverless.yml

---

## Core Controls

### CLOUD-01: IAM Least Privilege
**Control requirement**: IAM permissions must follow the principle of least privilege

- Prohibit wildcard permissions (`*`)
- Periodic permission review and cleanup
- Use roles instead of long-lived credentials
- Use conditional policies to restrict access scope

### CLOUD-02: Resource Access Policy
**Control requirement**: Resource access policies must be explicitly restricted

- Prohibit public access to S3/Blob storage
- Databases not exposed to the public internet
- API gateway authentication and authorization
- Resource tagging and classification

### CLOUD-03: Security Group Configuration
**Control requirement**: Security groups must be minimally open

- Prohibit 0.0.0.0/0 inbound rules (except for necessary ports)
- Open only the required ports
- Reference security groups instead of IP addresses
- Regularly audit security group rules

### CLOUD-04: Logging and Monitoring
**Control requirement**: Comprehensive logging and monitoring must be enabled

- Enable CloudTrail/Activity Log
- Enable VPC Flow Logs
- Configure security event alerts
- Centralized log storage and retention

### CLOUD-05: Encryption Configuration
**Control requirement**: Data must be encrypted at rest and in transit

- Storage encryption (EBS/S3/RDS encryption)
- Transport encryption (TLS enforced)
- Key management (KMS/Key Vault)
- Customer-managed keys (CMK)

### CLOUD-06: Network Architecture
**Control requirement**: Network architecture must be securely designed

- VPC/VNet isolation
- Deploy applications in private subnets
- NAT gateway for outbound traffic
- PrivateLink for service access

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-16-cloud-architecture.md
- reference-set-16-serverless-security.md

---

## STRIDE Mapping

| STRIDE | Applicable Controls |
|--------|---------------------|
| S | CLOUD-01 |
| T | CLOUD-02, CLOUD-05 |
| R | CLOUD-04 |
| I | CLOUD-02, CLOUD-03, CLOUD-05 |
| D | CLOUD-03, CLOUD-06 |
| E | CLOUD-01, CLOUD-02 |
