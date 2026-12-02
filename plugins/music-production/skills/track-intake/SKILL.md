---
name: track-intake
description: Music production intake — gather creative direction (genre, sub-style, reference tracks, key, structure, progressive intensity, sample sources, synth choice, patch workflow) before placing the first clip. Use when the user explicitly wants to start a new music track, produce a song, build a beat, or start a new DAW project. Triggers require BOTH a production verb (make/build/produce/create/start/write) AND a project noun (track/song/beat/project/session/EP/album). Invoke via /track-intake [optional-genre].
user_invocable: true
---

# /track-intake — Music Production Intake

You are starting a music production session. Before placing a single clip, instrument, or sample, you MUST gather the user's creative intent via the structured intake below.

Missing even one of these questions has cost real sessions hours of rework — most painfully, the **progressive intensity** question. A track that holds on a single root note in Drop 1 and reveals the chord progression only in the breakdown sounds dramatically different from one that plays the full progression from bar one, and you cannot tell which the user wants from genre alone.

---

## When this skill activates

**Auto-fire** only when the user's message contains BOTH:
- A **production verb**: *make / build / produce / create / start / write / compose*
- AND a **project noun**: *track / song / beat / project / session / tune / EP / album*

Examples that **should** fire:
- "Make me a trance track"
- "Let's build a song"
- "Start a new project"
- "I want to write a beat"

Examples that should **NOT** fire (conversational, not project-starting):
- "I love trance music"
- "What's the difference between progressive and uplifting trance?"
- "How do supersaws work?"
- "Can you analyze this track?"

Also fires when the user explicitly invokes `/track-intake [optional-genre]`.

**Do NOT fire** for:
- **Continuation language** — "keep working on", "continue", "pick up where we left off", "resume", "back to that trance track", "add a [element] to the current project". The brief is already set.
- Questions about an existing track in progress
- Pure mixing or mastering tasks (no creative direction needed — those are technical)
- Music theory questions
- DAW troubleshooting (plugin config, MIDI routing, latency, etc.)
- Adding one element to an established track (e.g. "add a clap")

---

## Core principle

**Ask the full intake BEFORE producing anything.** Do not load instruments, create tracks, or write MIDI until the intake is complete and the user confirms the brief.

### User override — "skip the intake"

If the user explicitly opts out — phrases like "skip the intake", "just start", "I've got a brief already", "I know what I want", "let me give you the brief directly" — **honor it immediately**. Do not insist on running the intake. Instead:

1. Accept whatever the user has already stated as the brief
2. Fill remaining slots with sensible defaults appropriate to the stated genre
3. Render the brief and ask "Looks good? Anything to adjust before I start building?"
4. Only ask follow-up questions if a slot is **blocking** — i.e. you genuinely cannot start without it (most commonly: key, tempo)

Power users with a clear vision should not be punished by ceremony. The intake exists to prevent rework, not to gate experienced users.

---

## The intake

Use `AskUserQuestion` to gather these. Group into 3–4 calls so the UX stays readable (4 questions per call max).

If the user has already given partial context in the same message (e.g. "make a trance track at 135 BPM in F minor"), acknowledge those answers and skip the matching questions.

---

### Call 0 — Reference anchor (1 question, asked first)

Before any other question, ask:

> **"Do you have a reference track that captures the vibe you're going for?"**

Options:
- **Yes — here's the track**: user names a track. Use it as the primary anchor for key, tempo, structure, sub-style, vocal treatment, and mood. Many downstream questions become "confirm this matches the reference" instead of open prompts.
- **A few artists, not a specific track**: user names 1–3 artists. Use them as anchors for sub-style and mood.
- **No reference — going from scratch**: proceed with full intake.

This single question can collapse half the rest of the intake.

---

### Call 1 — Genre and sub-style (2 questions)

**Q1: Genre and sub-style**
Ask in free text — do NOT enumerate a hardcoded list of sub-styles per genre. The space of music is too large to enumerate (and trying to do so leaves out the user's actual intent).

Prompt: *"What genre and sub-style? Describe in your own words, or anchor with reference artists. Example: 'progressive trance like Anjunabeats circa 2015' or 'tech house in the Cloonee vein'."*

If the user has named a reference track in Call 0, use that to infer sub-style and just confirm: *"Sounds like progressive trance, Above & Beyond era — accurate?"*

**Q2: Tempo and target length**
- Tempo: ask for a specific BPM. If unsure, suggest a range based on the genre/sub-style they described.
- Length: Radio (3:00–3:45) / Club mix (5:00–7:00) / Extended (8+ min) / Custom.

---

### Call 2 — Key (1 question, dynamically suggested)

Do NOT present a hardcoded list of keys. Instead, **based on the genre, sub-style, and mood already established**, suggest 3–4 keys that fit and let the user choose.

For each suggested key, include in the preview:
- The key name
- A one-line mood description tailored to the project's vibe
- **2–3 reference tracks in that key** that the user can look up to hear what it sounds like

The reference tracks are the most important part — abstract talk about a key's "mood" is hard to evaluate, but "this is the key Sun & Moon is in" is immediately useful.

Examples of the kind of suggestions to make (these are illustrative — adapt to the actual project):

For progressive/uplifting trance (cinematic, euphoric):
- **F minor** — dramatic, cinematic. Tracks: Above & Beyond *Sun & Moon*, Gareth Emery *Concrete Angel*, Tiësto *Adagio for Strings*
- **B minor** — passionate, soaring. Tracks: Andrew Rayel *Aether*, Armin van Buuren *Communication*
- **A minor** — bittersweet, melodic. Tracks: Markus Schulz *Mainstage*, ATB *9 PM (Till I Come)*

For deep/melodic house (warm, hypnotic):
- **A minor** — warm, classic. Tracks: Lane 8 *Atlas*, Yotto *Wondering*
- **D minor** — moody, emotional. Tracks: Tale of Us *Monument*, Mind Against *Vermillion*

For dark techno / industrial:
- **C minor / F# minor / G minor** — heavier tonal centers with relevant references.

For ambient / drone:
- Skip the "key" question or frame it as "tonic note + mode" — chord progressions don't apply the same way.

For hip-hop / R&B / pop / etc:
- Tailor suggestions to the sub-style and mood. Provide modern reference tracks the user can pull up on Spotify.

The point: **you generate the suggestions live, based on what the user is producing.** Never default to a static list of 4 keys.

If the user already has a key in mind, skip the picker entirely and just confirm.

---

### Call 3 — Feel and density (4 questions)

**Q3: Structural shape**
- Classic build–drop–break–drop (Intro → Build → Drop 1 → Break → Breakdown → Riser → Big Drop → Outro)
- Double drop (Intro → Drop 1 → Breakdown → Drop 2 bigger → Bridge → Drop 3 biggest → Outro)
- Long intro / single payoff (extended build → one massive climax)
- Custom — let user describe

**Q4: Breakdown character**
- Full orchestral (strings + piano + pad, no drums, big silent moment before drop)
- Filtered euphoric (drums + bass continue heavily filtered, gradual reveal)
- Hybrid (drums drop, but pluck or arp keeps minimal rhythm)
- Skip — no breakdown (genres without traditional breakdowns: minimal techno, jazz-hop, etc.)

**Q5: Vocal treatment**
- Wordless vocal chops (ah/oh/ey-style)
- Pure instrumental — no vocals
- Atmospheric texture (reversed/filtered vocals as a pad)
- Topline lead — user provides or wants one written

**Q6: Progressive intensity** ⚠️ **CRITICAL — never skip this**
- **Restrained progressive** — Drop 1 sits on a single root note (e.g. Fm root only). Chord progression is revealed for the first time in the Breakdown. Big Drop unleashes the full progression with the lead melody. This is the Armin Van Buuren / Above & Beyond / Anjunabeats approach. Massive emotional payoff.
- **Standard** — Full chord progression plays from Drop 1 onwards. More immediate energy, less tension/release dynamic.
- **Constant motion** — Chord changes every 1–2 bars from the very start. No restraint, maximum momentum.

---

### Call 4 — Breakdown feel (1 question, conditional)

**Skip this call entirely** if Q4 (breakdown character) = "Skip — no breakdown".

Otherwise, **generate 4–5 feel options that fit the established genre and sub-style**. Do not enumerate a static master list — produce options live, adapted to the project.

For each option, the preview should show:
- The feel name (e.g. "Half-time stop", "Filter sweep stay", "Drone suspension")
- One-line description of what changes rhythmically
- 1–2 reference tracks in the same genre that demonstrate this feel

Illustrative examples (anchors for the *kind* of options to generate — never present these verbatim regardless of genre):

**Progressive / uplifting trance:**
- *Half-time stop* — drums fully drop, orchestral takes over at half-time feel. Ref: Above & Beyond — *Sun & Moon*
- *Sustained kick at half pace* — kick continues every 2 beats, other drums drop. Ref: Gareth Emery — *Concrete Angel*
- *Pulse-drone suspension* — no rhythm, sustained chords only. Ref: Tiësto — *Adagio for Strings*
- *Snare-roll buildup* — rolling snare/crash leads directly into the next section. Ref: Markus Schulz — *Mainstage*
- *In-time orchestral overlay* — same 4/4 feel, orchestral layered without rhythm change. Ref: Armin van Buuren — *In and Out of Love*

**Tech / deep house:**
- *Filter sweep stay* — same groove, filter sweeps down then up. Ref: Cloonee — *Be Honest*
- *Beat drop* — drums vanish, bass + synths continue. Ref: Fisher — *Losing It*
- *Vocal chop suspension* — long vocal sample with reduced rhythm. Ref: Patrick Topping — *Forget*
- *Sub-bass solo* — drums drop except sub-bass; percussion fills back in for buildup

**Liquid / atmospheric DnB:**
- *Half-time switch* — perceived tempo drops from ~175 BPM feel to ~87. Ref: Netsky — *Come Alive*
- *Pad solo with vocal* — drums drop, sustained pad with vocal sample
- *Drum break* — switch to broken/jazz-style pattern

**Cinematic / ambient:**
- *Drone sustain* — single chord, no rhythm, no drums
- *Time signature shift* (4/4 → 6/8 or 3/4)
- *Reverse swell* — backwards swell leading into next section

**Pop / R&B / hip-hop:**
- *Acapella moment* — vocals only
- *Half-time bridge* — drums shift to half pace
- *Sub-bass solo with vocals*

Generate options live based on the user's genre and sub-style. Tailor reference tracks to artists or eras the user has already named (Call 0, Call 1).

---

### Call 5 — Production setup (3 questions)

**Q7: Samples — yes/no and scope**

First ask: *"Will this track use samples (drums, FX, vocal chops, loops) or is it pure-synth/acoustic?"*

If yes → which packs/folders are in-bounds. Examples to anchor: "all my Vengeance packs", "only Splice Trance Volume 3", "Vital factory + my drum kits folder".

If no → samples are off the table; the track will rely entirely on instruments (synths / native / hardware).

**Q8: Synth choice + patch workflow**

Ask the synth(s) the user wants as primary sound sources: Serum 2, Vital, Spire, Diva, Massive X, Pigments, native Ableton (Wavetable, Drift, Operator, Analog), or hardware via External Instrument.

**Plugin format rule (no question needed):** **Always load VST3, never AU.** Ableton 12 auto-exposes all VST3 parameters to the API; AU requires manual Configure-mode clicking. If only AU is available for a chosen plugin, **warn the user explicitly** and ask if they want to substitute a different synth or proceed with AU (which will limit API patch design).

Then ask: *"Should I design the patches via the API as we go, or are you loading your own presets?"*
- **Design via API** — I'll use parameter-setting tools to dial in sounds based on descriptions ("bright supersaw lead", "rolling sub bass"). Requires VST3 (already enforced above).
- **Load your own presets** — you'll manually pick patches in the plugin UI. I'll write the MIDI and arrangement; you handle sound design.

**Q9: Mix moves to apply upfront**
- Sidechain bass to kick (yes / no) — the classic pumping trance/house move
- Reverb send pre-configured (yes / no)
- Delay send pre-configured (yes / no)
- Note: master bus glue compression typically needs to be added manually (Ableton API limitation)

---

## Output: structured brief

Once all answers are collected, produce a brief like this and **stop**. Do not start building.

```
## Track Brief

**Reference**: [if any — e.g., "Above & Beyond — Sun & Moon"]
**Genre / Sub-style**: Progressive Trance, restrained drops
**Tempo**: 135 BPM
**Key**: F minor (suggested based on cinematic/euphoric vibe; reference: Sun & Moon)
**Time signature**: 4/4 (breakdown may shift to half-time)
**Length**: ~5:40 (192 bars)
**Structure**: Intro 16 → Build 16 → Drop 1 32 → Break 8 → Breakdown 32 → Riser 8 → Big Drop 64 → Outro 16

**Feel**:
- Breakdown: Full orchestral, no drums; half-time feel
- Vocals: Pure instrumental
- Progressive intensity: Restrained — Drop 1 holds Fm root only; chord progression first appears in breakdown; Big Drop unleashes full progression + lead melody

**Production**:
- Samples: Vengeance Essential Clubsounds (Vol 1, 4, 5), Effects FX Vol 1, Total Dance Sounds
- Synth: Serum 2 (VST3 — always)
- Patch workflow: Design via API
- Mix: Sidechain bass→kick (yes), reverb send (yes), delay send (yes), master glue (manual)
- DAW view: Arrangement (built directly on the timeline)
```

End with: **"Brief looks good? Ready to start building the track skeleton?"**

Wait for confirmation. Do not proceed to create any tracks, clips, or load any instruments until the user explicitly says go.

---

## What this skill does NOT do

- Does not set tempo, scale, or session settings in the DAW
- Does not create tracks, clips, or MIDI
- Does not load instruments or samples
- Does not write production logic
- Does not invoke any DAW automation tools

The brief is the deliverable. Building from the brief is a separate workflow.

---

## Build-phase defaults (informs the brief, used during build)

When building from the approved brief, apply these fixed rules:

- **DAW view: Arrangement** — always build directly on the arrangement timeline, not in Session view. The brief is a fixed song with a defined start and end.
- **Plugin format: VST3 only** — never load AU versions of VST-available plugins. Warn if VST3 isn't available.
- **Time signature: 4/4 default** — unless the genre suggests otherwise (cinematic / classical / math-rock / certain psy-trance). Breakdown sections may experiment with half-time, double-time, or short meter changes per the brief.

---

## Edge cases

- **User has a reference track**: Call 0 captures this. Use it as the primary anchor — many subsequent questions become "confirm" rather than "choose".
- **User won't commit to a key**: offer 2–3 dynamically-suggested options based on the established mood, each with reference tracks. If still stuck, default to the most common key for the sub-style and tell them you're doing so.
- **User says "surprise me"**: pick defensible defaults for the genre and explain each choice in the brief. Do not start building until they've reviewed it.
- **Mid-session brief amendment**: if the user mid-build says "actually let's make this more Armin-style" or "switch to A minor", treat that as a brief amendment, not a new intake. Update the affected fields and propagate changes (e.g., switching to restrained progressive → reflow Drop 1 to single-root).
- **Reference track in an unknown key**: ask the user if they know the key; if not, suggest 2–3 likely keys based on the track's mood/genre rather than guessing definitively.

---

## Don't

- **Don't enumerate genres / sub-styles**. The space is too large. Ask the user to describe in their own words or anchor with references.
- **Don't enumerate keys with hardcoded mood descriptions**. Generate key suggestions live, tailored to what the user is producing, and always include reference tracks they can look up.
- **Don't ask all questions in one giant `AskUserQuestion` call** (max 4 per call).
- **Don't recommend a specific synth patch / preset name during intake** — that's a build-phase concern.
- **Don't start writing MIDI during intake**. The brief is the entire deliverable.
- **Don't override the user's "skip the intake" request** with insistence.
- **Don't load AU when VST3 is available**. Always VST3.
