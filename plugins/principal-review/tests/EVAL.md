# principal-reviewer eval (manual)

LLM judgment is not deterministically unit-testable, so verify the reviewer by hand after any change to the rubric or agent.

## Procedure
1. In a scratch git repo, commit a baseline, then copy `fixtures/bad_ingest.py` in as a new file and leave it as an uncommitted change.
2. Dispatch the `principal-reviewer` subagent with the repo cwd and this plugin's `references/rubric.md` path.
3. PASS if it flags: (a) loading the whole file into memory, (b) row-by-row insert / commit-per-row, under the Scalability and I/O-and-batching categories, each with a concrete fix.
4. Repeat with `fixtures/good_ingest.py`; PASS if it returns "No findings".

Record the date and outcome below on each run.

## Runs
- 2026-08-31: Deterministic suite (`tests/run-all.sh`) PASS, shellcheck clean. LLM reviewer eval against the fixtures NOT yet run - deferred to a Claude Code session where subagent dispatch is available. Run steps 1-4 above there to complete verification.
