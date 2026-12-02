# music-production

Claude Code plugin for music production workflows. Distinct from the pentest-* plugins in this marketplace — this is for DAW-based composition, arrangement, and sound design tasks.

## Skills

### `/track-intake`

Structured creative-direction interview for the start of any new music project. Runs **before** any clips, instruments, or samples are placed in the DAW. Catches decisions that are expensive to revisit mid-build:

- Genre + sub-style (e.g. trance → uplifting vs progressive vs tech)
- Key and emotional palette (with mood/chord previews)
- Tempo and target length
- Structural shape (classic / double drop / long intro / custom)
- **Progressive intensity** — whether Drop 1 stays on a single root or unleashes the full chord progression. The "Armin lesson": restrained drops feel bigger when the breakdown finally reveals the chord movement.
- Breakdown character (orchestral / filtered euphoric / hybrid)
- Vocal treatment (chops / instrumental / atmospheric / topline)
- Sample library scope (which packs are in-bounds)
- Synth plugin + format (VST3 strongly preferred — auto-exposes parameters to Ableton's API; AU requires manual Configure mode)
- Mix moves to apply upfront (sidechain bass→kick, master glue, reverb sends)

Output is a structured brief. The skill explicitly **does not** create tracks, clips, or load instruments — that's a separate workflow once the brief is approved.

**Triggers**: "make a track", "build a song", "produce a [genre]", "start a new Ableton project", "/track-intake [genre]".

## Why this exists

Built after a session where mid-project corrections were required because critical decisions weren't surfaced at the start — most notably the difference between "all chord progressions from bar one" vs the Armin Van Buuren / Above & Beyond "single-root tension that resolves in the breakdown" approach. One question upfront prevents hours of clip-deletion and re-placement.
