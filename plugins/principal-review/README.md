# principal-review

Holds implementations to a principal-engineer bar with two gates that share one rubric (`references/rubric.md`).

## Gate 1 - Design gate (`principal-design-review` skill)
Model-invoked during planning, after `verify-spec`. Reviews the chosen approach for scalability, memory, and maintainability before code exists. Returns `sound` / `risks` / `must-revise`.

## Gate 2 - Code gate (`Stop` hook -> `principal-reviewer` subagent)
When a task finishes, a `Stop` hook checks whether code changed. If so, it blocks once (guarded by `stop_hook_active`) and instructs the agent to run the `principal-reviewer` subagent over the diff, applying the rubric, before completing.

## Rubric
Scalability/memory, algorithmic complexity, I/O/batching, resource lifecycle, maintainability, silent failures - plus Go/Python/TypeScript cheat-sheets. Edit `references/rubric.md` to tune both gates at once.

## Tests
`bash tests/run-all.sh` runs the deterministic checks and shellcheck. `tests/EVAL.md` is the manual reviewer eval against `tests/fixtures/`.
