# finding-sentinel

Validates security findings against the actual source code before they are acted
on or published. Confirms each finding exists, reclassifies severity from
exploitability evidence, and maintains a cumulative threat model document that
evolves across releases.

## When to use

- After a threat-model or review skill has produced findings
  (`openai-security-threat-model`, `differential-review`,
  `openai-security-best-practices`, `security-pen-tester`, ...).
- To check a security report file for accuracy against the current codebase.
- To keep a living threat model up to date across releases.

Trigger phrases: "validate these findings", "check if these vulnerabilities are
real", "verify threat model", "validate security report".

## Layout

- `skills/finding-sentinel/SKILL.md`: the two-phase workflow.
- `references/`: finding parser, exploitability model, reclassification table,
  output templates.
- `examples/`: a sample input report, the validation report it produces, and a
  cumulative threat model document. The secrets in them are fake placeholders.
