---
name: polish-review
description: Use when asked to be hyper-critical about how an app's pages look, to find screens that are too busy, wordy, cluttered or unpolished, or to review every page for calm and clarity on phone and desktop. Produces per-page scores, before/after designs and phased fixes.
---

# Polish review

## Overview

Judge every page the way a picky user does on a phone: in the first glance, does the page answer
its one question, or does it make you read? Rule and fact reviews catch wrong data; this review
catches **noise**: too many things competing for the eye, text that explains the obvious, and
styling that looks unfinished. Output is a scored page list, a before/after review page, and phases
ready to file as a plan. Nothing is built during the review.

## The standard (what "busy" means)

Flag each of these, quoting the exact text or naming the element:

1. **Explaining the obvious**: a sentence under a label whose control already says it ("Read every:
   How often its round runs").
2. **Said twice**: a value repeated down a column when the page is already filtered to it, a status
   bar that restates the item below it, the same sentence on many rows, a heading and its first line
   saying the same thing.
3. **Chip and border overuse**: rows of chips for things that read fine as one muted text line;
   bordered bars or boxes around single words; more than one chip row per card.
4. **Type mixing**: code/mono font in headings or sentences; mono only belongs on ids in tables.
5. **Wrapping**: labels or captions breaking one word per line, ids cut mid-word, tables that
   squeeze instead of stacking at phone width.
6. **Colour noise**: amber where the person has nothing to do, red where nothing is broken or
   missing, more than one alert colour per row.
7. **Orphans and dead weight**: lone icon buttons, empty panels, "0 …" lines, debug-looking text
   (raw ids, hashes, ISO dates, enum values), counts nobody acts on.
8. **No first-screen answer**: the page's main question (what needs me, what is reachable, what
   failed) is not answered above the fold.
9. **Long sentences where a fact line would do**: prefer "No sign-in on HTTPS · threat model rev 2"
   over a sentence.

When in doubt, drop it. Fewer elements beat clever ones.

**Calm is not flat.** Remove noise, never hierarchy. Keep (or add) a few designed elements that
carry meaning: a filled badge for what matters most, a progress or urgency meter, icons with words,
soft step chips for a route. Prefer fills and weight over borders. A fix that turns every row into
same-weight plain text has failed. Every before/after must look more designed, not just emptier.


## Process

1. **Find the routes.** Use the app's own UI check walk list if it has one (every route plus seeded
   detail pages), else the router. Include open drawers, menus, folds and dialogs that matter.
2. **Capture.** Run the app from a clean checkout on a free local port (never one the user reserves),
   with demo data. Screenshot each state at 390x844 and 1280x900, dark and light. Keep page text dumps.
3. **Score.** Each page 1-5 for calm at each width (5 = answers its question at a glance, nothing to
   remove). List its noise using the standard above, with screenshot and quote. Write one line: what
   its first screen should answer.
4. **Redesign the worst.** For every page scoring 3 or less: what to remove, merge, fold or restyle,
   each tied to the rule it follows. Show before (real screenshot) and after (simple mockup) at 390
   and 1280 on one review page.
5. **Find the patterns.** Group repeats across pages; give each one app-wide fix, the design-doc rule
   to add so it stays fixed, and the existing automated UI check that could catch it next time
   (extend a check; do not add a new test file).
6. **Phase it.** At most 6 phases, worst-looking and most-used pages first, each with acceptance
   criteria stated as what a person sees at 390 and 1280. Mark overlaps with work already in flight.
7. **Gap-check** the review page (with a design gap-check skill if one is installed), then show it
   to the user as a page they can open.

## Output

- A short answer: the five worst pages and the three patterns that cause most of the noise.
- A table: page, score at 390 / 1280, top noise, first-screen answer.
- The review page (before/after), the pattern list with rules and checks, and the phases.

## Common mistakes

- Reporting facts or rule breaks only. That is a visual-rules review; this one is about noise.
- Proposing new features to fill space. Remove before you add.
- Judging only desktop. The phone view is where busy pages fail first.
- Leaving fixes as chat. They go into phases a plan can file.
