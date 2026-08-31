---
name: principal-design-review
description: Review a plan or chosen implementation approach at a principal-engineer bar for scalability, memory footprint, and maintainability BEFORE any code is written. Use during planning - after verify-spec - when a plan involves large data volumes, file or stream I/O, batch processing, database inserts, or any explicit "will this scale" concern.
user_invocable: true
---

# principal-design-review

You review the chosen approach, not code - at this phase little or no code exists.
Run after `verify-spec`: it checks the plan's facts; you check the plan's approach.

**Announce:** "Using principal-design-review to pressure-test the approach."

## Procedure
1. Read the rubric at `../../references/rubric.md` (relative to this skill). It is the single source of criteria.
2. Read the plan/spec under review and skim the code it will touch, to ground the critique in reality.
3. Evaluate the approach against every core rubric category and the cheat-sheet for each language in play. For each risk, state the concrete failure at scale or in maintenance and the change that avoids it.
4. Return one verdict:
   - `sound` - holds at scale and is maintainable; note why.
   - `risks` - list the specific concerns the plan should acknowledge or mitigate.
   - `must-revise` - list blocking recommendations; the plan should change before implementation.

## Output
Advisory. Present the verdict and any findings, then hand back to the brainstorming user-review gate so the human can fold changes into the plan.
Do not edit code. Do not open a plan or spec file for writing unless asked.
