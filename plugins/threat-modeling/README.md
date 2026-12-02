# threat-modeling

AI-native 8-phase STRIDE threat modeling skill. Adapted from
[fr33d3m0n/threat-modeling](https://github.com/fr33d3m0n/threat-modeling) (BSD-3-Clause)
with local modifications:

- Chinese-language content translated to English; multi-language adaptation feature removed
- `--lang` flag removed
- New `--output=<path>` flag (default `./threat-model-output/`) replaces the hardcoded
  `Risk_Assessment_Report/` directory
- All output filenames lowercased (deliverables and phase reports)
- Phase instruction files renamed to lowercase (`p1-*.md` … `p8r-*.md`)

## Usage

```bash
# Default output: ./threat-model-output/
/threat-modeling @my-project

# Custom output directory
/threat-modeling @my-project --output=./security-review

# Detailed per-VR analysis reports
/threat-modeling @my-project --detailed

# Debug mode publishes internal YAML data files
/threat-modeling @my-project --debug
```

See `skills/threat-modeling/SKILL.md` for the full skill definition and
`skills/threat-modeling/WORKFLOW.md` for orchestration details.

## Requirements

- Python 3.10+
- SQLite3 (for knowledge base queries via `kb` wrapper)

## License

BSD-3-Clause (inherited from upstream).
