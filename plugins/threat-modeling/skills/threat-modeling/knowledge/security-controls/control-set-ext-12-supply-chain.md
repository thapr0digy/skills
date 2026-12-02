<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 13: Supply Chain Security (SUPPLY)

**Domain**: SUPPLY - Supply Chain Security
**Version**: 1.0
**Last Updated**: 2025-12-30

---

## Overview

Supply chain security control set, applicable to dependency management and build pipelines. Loaded on demand when the following trigger conditions are detected:
- package.json / package-lock.json
- requirements.txt / Pipfile
- pom.xml / build.gradle
- go.mod / go.sum
- Cargo.toml

---

## Core Controls

### SUPPLY-01: Dependency Vulnerability Scanning
**Control requirement**: All dependencies must undergo vulnerability scanning

- Integrate into the CI/CD pipeline (npm audit/pip-audit/snyk)
- Block builds with high-severity vulnerabilities
- Periodically scan deployed applications
- Vulnerability remediation SLA (Critical: 24h, High: 7d)

### SUPPLY-02: Dependency Pinning
**Control requirement**: Dependency versions must be pinned

- Use lock files (package-lock.json, Pipfile.lock)
- Prohibit range version specifiers (`^`, `~`, `*`)
- Regularly review and update dependencies
- Document the rationale for dependency updates

### SUPPLY-03: SBOM Generation
**Control requirement**: A Software Bill of Materials must be generated and maintained

- Generate an SBOM on every build (CycloneDX/SPDX)
- SBOM storage and version management
- Support vulnerability traceability queries
- Compliance report generation

### SUPPLY-04: Source Verification
**Control requirement**: Dependency sources must be verifiable

- Use official/trusted repositories
- Verify package integrity (checksum/signature)
- Access control for private repositories
- Prohibit installing unpublished packages directly from Git

### SUPPLY-05: CI/CD Pipeline Security
**Control requirement**: Build pipelines must be securely configured

- Version-control pipeline configuration
- No hardcoded secrets in pipelines
- Least-privilege execution
- Signed build artifacts

### SUPPLY-06: License Compliance
**Control requirement**: Dependency licenses must be compliant

- License scanning and review
- Prohibit incompatible licenses
- Maintain a license allowlist
- Legal compliance documentation

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-13-dependency-management.md
- reference-set-13-supply-chain-security.md
- reference-set-13-npm-security.md
- reference-set-13-cicd-security.md

---

## STRIDE Mapping

| STRIDE | Applicable Controls |
|--------|---------------------|
| S | SUPPLY-04 |
| T | SUPPLY-01, SUPPLY-02, SUPPLY-05 |
| I | SUPPLY-03 |
| E | SUPPLY-05 |
