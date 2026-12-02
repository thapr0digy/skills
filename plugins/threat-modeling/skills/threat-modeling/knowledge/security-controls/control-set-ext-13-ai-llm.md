<!-- Threat Modeling Skill | Version 3.2.0 (20260512a) | https://github.com/fr33d3m0n/threat-modeling | License: BSD-3-Clause -->

# Control Set 14: AI/LLM Security (AI)

**Domain**: AI - AI/LLM Security
**Version**: 1.0
**Last Updated**: 2025-12-30

---

## Overview

AI/LLM security control set, applicable to large language model and AI agent applications. Loaded on demand when the following trigger conditions are detected:
- openai API calls
- anthropic API calls
- langchain/llamaindex imports
- Local model loading (transformers/llama.cpp)

---

## Core Controls

### AI-01: Prompt Injection Prevention
**Control requirement**: Must defend against prompt injection attacks

- Isolate user input from the system prompt
- Sanitize and escape inputs
- Use structured prompt templates
- Detect and block injection attempts

### AI-02: Output Validation
**Control requirement**: LLM output must be validated before use

- Validate output format (JSON Schema)
- Filter sensitive information
- Sandbox validation before code execution
- Detect and flag hallucinations

### AI-03: Model Access Control
**Control requirement**: Model access must be controlled

- Secure storage and rotation of API keys
- Rate limiting to prevent abuse
- Per-user access control
- Audit logging of all calls

### AI-04: Data Isolation
**Control requirement**: Sensitive data must not leak to the model

- Redact PII before sending
- Detect sensitive data in the context window
- Prohibit training data containing sensitive information
- Data classification and labeling

### AI-05: Agent Action Control
**Control requirement**: AI agent actions must be restricted

- Action allowlist mechanism
- Human confirmation for high-risk operations
- Restrict resource access scope
- Rollback and undo capabilities

### AI-06: Model Security
**Control requirement**: The model itself must be secure

- Verify model file integrity
- Prevent model theft / extraction
- Defense against adversarial examples
- Model version management

---

## L4 References

Refer to the `references/` directory for detailed practice guides:
- reference-set-14-ai-agent-security.md
- reference-set-14-prompt-injection-prevention.md

Internal references:
- llm-threats.yaml

---

## STRIDE Mapping

| STRIDE | Applicable Controls |
|--------|---------------------|
| S | AI-03 |
| T | AI-01, AI-05 |
| R | AI-03 |
| I | AI-02, AI-04, AI-06 |
| D | AI-03 |
| E | AI-05 |
