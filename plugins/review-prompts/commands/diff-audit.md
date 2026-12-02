---
description: Security-focused differential review of a PR, commit, or diff, with mandatory adversarial passes and per-platform threat modeling layered on top of the differential-review skill.
argument-hint: <PR URL | commit range | diff path>
---

Perform a security-focused differential review of: $ARGUMENTS

Invoke the `differential-review:diff-review` skill for the workflow. **Do not reimplement its phases**; let the skill drive the structure. Apply the following augmentations on top of the skill's standard methodology — these take precedence over the skill's defaults where they conflict.

## Augmentations

### 1. Phase 5 (adversarial analysis) is mandatory, not optional

Dispatch the `differential-review:adversarial-modeler` subagent for any change that touches filesystem validation, path handling, authentication, authorization, cryptography, input parsing, deserialization, IPC, or OS APIs (syscalls, ACLs, capabilities, sandbox boundaries). Do not skip Phase 5 because the change "looks small" or because tests are present.

### 2. Defeat the verification-vs-enumeration trap

For each defense the PR adds, do not stop at "this defense correctly implements its named purpose." Instead:

1. Identify the **precondition** the defense relies on (e.g., "attacker can create files in this directory," "attacker controls this input field," "attacker has user-level access on this OS").
2. Enumerate **every attack class** that shares that same precondition — not just the one the PR's comments name. The PR author's framing is one attack at most; treat it as a starting point, not an exhaustive list.
3. For each enumerated attack, confirm the new defense covers it. If not, flag the gap.

This catches the failure mode where defensive code includes prose about a specific attack (e.g., "junction LPE on Windows") and you grade the defense against that attack without asking "what else does the same precondition enable?" (e.g., "any unprivileged user can pre-create a directory at this path with hostile inheritable ACLs").

### 3. Per-platform threat models built from scratch

For platform-specific code (`golang.org/x/sys/windows`, `unix.*`, syscalls, OS-tagged build files), build a **separate** threat model per platform before evaluating defenses. Do not map assumptions from one platform onto another.

For Windows specifically, enumerate explicitly before review:
- Default DACL on drive roots (`C:\` allows Authenticated Users to create children; non-system drives often grant Modify to Authenticated Users).
- ACL inheritance semantics + `CREATOR OWNER` resolution at creation time.
- Junction vs symbolic link privilege requirements (junctions require none).
- Reparse point handling (`FILE_FLAG_OPEN_REPARSE_POINT`, `FILE_ATTRIBUTE_REPARSE_POINT`).
- Alternate Data Streams.
- Shared-handle / `FILE_SHARE_*` semantics.

For Linux/POSIX specifically, enumerate:
- `O_NOFOLLOW` only protects the leaf; intermediate components are followed.
- `openat`/`linkat`/`renameat` semantics vs path-string ops; `openat2` `RESOLVE_*` flags.
- Default permissions of common mount-point parents; capabilities of the running uid.
- umask interaction with mode arguments.
- Bind mounts, user namespaces, and per-mount-namespace visibility.

### 4. Adversarial self-review pass before delivery

After producing the draft report, do a second pass with the explicit goal of attacking your own findings:

- For each finding marked "not exploitable" or "closed by this PR," state the **prerequisites** under which it would re-open. Check whether those prerequisites hold under realistic assumptions.
- For each defense you graded as "correct," apply augmentation #2 again — enumerate sibling attacks sharing its precondition.
- For each "won't fix" or "out of scope" item, state explicitly what makes it out of scope and whether that scope boundary is itself a security assumption.

Findings that survive this pass go in the final report.

### 5. Output

- **Inline summary** in the chat reply: TL;DR, finding count by severity, top 3 by impact.
- **Markdown report saved** to the Obsidian vault under `superpowers/<project>/reviews/YYYY-MM-DD-<slug>.md`, where `<project>` is the basename of the working directory or repo and `<slug>` is a short identifier for the change (e.g., `pr540-junction-toctou`).

## Honesty requirements

- If `gh` CLI isn't authenticated, say so and fall back to the local checkout (or ask).
- If a skill subagent doesn't run for any reason, state it; do not pretend Phase 5 happened if it didn't.
- If you find yourself rationalizing why an augmentation doesn't apply ("this isn't really OS-specific," "the precondition isn't actually attacker-reachable"), state the rationalization explicitly in the report so a reader can challenge it. Suppressed rationalizations are how this skill fails.

## Why these augmentations exist

These are not generic best practices — each one closes a specific failure mode observed in past reviews:

- (#1) The skill's Phase 5 is gated on subjective "HIGH RISK" classification; the model often grades changes as MEDIUM and skips it.
- (#2) PR comments that explain an attack prime the reviewer to verify-the-named-defense rather than enumerate-the-attack-class.
- (#3) Multi-OS code is reviewed with the dominant platform's mental model; subtler platform quirks (Windows ACLs being the canonical case) get missed.
- (#4) First-pass findings stabilize on a coherent story; without explicit adversarial re-examination, gaps in that story don't surface.
