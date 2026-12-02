<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 15: Mobile Security (MOBILE)

**Domain**: MOBILE - Mobile Security
**Version**: 1.0
**Last Updated**: 2025-12-30

---

## Overview

Mobile security control set, applicable to iOS/Android native and cross-platform applications. Loaded on demand when the following trigger conditions are detected:
- iOS projects (*.xcodeproj, Podfile)
- Android projects (build.gradle, AndroidManifest.xml)
- React Native (react-native.config.js)
- Flutter (pubspec.yaml)

---

## Core Controls

### MOBILE-01: Secure Local Storage
**Control requirement**: Local storage must be protected with encryption

- Use platform-provided secure storage (Keychain/Keystore)
- Encrypt sensitive data at rest
- Prohibit cleartext storage of credentials
- Clear data on application uninstall

### MOBILE-02: Transport Security
**Control requirement**: Network transport must be secure

- Enforce HTTPS communication
- Certificate pinning
- Prohibit insecure TLS configurations
- Detect proxy / man-in-the-middle attacks

### MOBILE-03: Code Protection
**Control requirement**: Application code must be protected

- Code obfuscation (ProGuard/R8/SwiftShield)
- Prevent decompilation and debugging
- Resource file encryption
- Implement sensitive logic on the server side

### MOBILE-04: Runtime Protection
**Control requirement**: The runtime environment must be secure

- Detect jailbroken/rooted devices
- Prevent dynamic injection
- Integrity verification
- Debugger detection and blocking

### MOBILE-05: Authentication Security
**Control requirement**: Mobile authentication must be secure

- Biometric integration (Face ID/Touch ID)
- Secure session management
- Device binding and registration
- Offline authentication policy

### MOBILE-06: Data Leakage Prevention
**Control requirement**: Prevent data leakage

- Prohibit sensitive data on the clipboard
- Screenshot protection
- Log redaction
- Third-party SDK review

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-15-mobile-security.md
- reference-set-15-certificate-pinning.md

---

## STRIDE Mapping

| STRIDE | Applicable Controls |
|--------|---------------------|
| S | MOBILE-04, MOBILE-05 |
| T | MOBILE-03, MOBILE-04 |
| R | MOBILE-05 |
| I | MOBILE-01, MOBILE-02, MOBILE-06 |
| D | MOBILE-04 |
| E | MOBILE-04, MOBILE-05 |
