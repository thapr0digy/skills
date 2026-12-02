<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 12: Infrastructure Security (INFRA)

**Domain**: INFRA - Infrastructure Security
**Version**: 1.0
**Last Updated**: 2025-12-30

---

## Overview

Infrastructure security control set, applicable to containerized, orchestration, and IaC environments. Loaded on demand when the following trigger conditions are detected:
- Dockerfile
- docker-compose.yml
- kubernetes/*.yaml
- helm chart
- terraform/*.tf

---

## Core Controls

### INFRA-01: Container Image Security
**Control requirement**: Container images must undergo security scanning and signature verification

- Use minimal base images (distroless/alpine)
- Integrate image scanning into the CI/CD pipeline
- Prohibit use of the `latest` tag
- Enforce image signature verification (cosign/notary)

### INFRA-02: Container Runtime Security
**Control requirement**: Container runtimes must follow the principle of least privilege

- Prohibit privileged containers (`privileged: false`)
- Prohibit running as root (`runAsNonRoot: true`)
- Read-only root filesystem (`readOnlyRootFilesystem: true`)
- Restrict capabilities (`drop: ALL`)

### INFRA-03: Resource Limits
**Control requirement**: All containers must have resource limits configured

- CPU limits (`resources.limits.cpu`)
- Memory limits (`resources.limits.memory`)
- Storage quota limits
- PID limits to prevent fork bombs

### INFRA-04: Network Segmentation
**Control requirement**: Networks must be segmented and isolated

- NetworkPolicy restricting inter-Pod communication
- Service mesh mTLS (Istio/Linkerd)
- Ingress/Egress traffic control
- Sensitive services not exposed to the public internet

### INFRA-05: Secrets Management
**Control requirement**: Sensitive information must not be hardcoded in configuration

- Use external secrets management (Vault/AWS Secrets Manager)
- Encrypted storage of Kubernetes Secrets
- Prohibit storing sensitive data in environment variables
- Automated key rotation mechanisms

### INFRA-06: Infrastructure as Code Security
**Control requirement**: IaC templates must undergo security scanning

- Static scanning (checkov/tfsec/terrascan)
- Sensitive data not committed to version control
- Changes must go through an approval process
- Drift detection and remediation

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-12-docker-security.md
- reference-set-12-kubernetes-security.md
- reference-set-12-iac-security.md

---

## STRIDE Mapping

| STRIDE | Applicable Controls |
|--------|---------------------|
| S | INFRA-02, INFRA-05 |
| T | INFRA-01, INFRA-06 |
| I | INFRA-04, INFRA-05 |
| D | INFRA-03 |
| E | INFRA-02, INFRA-04 |
