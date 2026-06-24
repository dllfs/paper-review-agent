# Grounded Calibration Examples

Real supervisor revisions used to calibrate the `paper-structure-mapping` skill
on authentic voice and typical severity. Same format as the calibration block in
`SKILL.md` and as `supervisor-agent`'s `grounded-examples.md`:

```
[Source | Date] LABEL (SEVERITY): "before text"
→ Supervisor action: "after text"
→ Interpretation: what the comment means
→ Fix: the rule to apply
```

To improve the agent, add more before/after pairs here in this format. The more
real revisions it can reference, the better it generalises across topics.

---

## Source: QRSE to mMP-SENet (Prof. Chng's revision of an IEEE-SPL submission)

"Before" is the student's `QRSE` draft. "After" is the supervisor's revised
title and abstract. This single revision touches checklist items 1 to 5.

```
[ES | 2026] TITLE-OPAQUE + NAMING (MUST-FIX):
  Before title: "QRSE: A Speech Enhancement Model with Quality-Aware
  Reference Selection for Ad-Hoc Microphone Arrays"
  Body mixes "QRSE", "QRSE w/o Router", "router" / "Channel Router",
  "CTF backbone" for the same two things.
→ Supervisor action: retitled to
  "Multi-Channel MP-SENet with Quality-Aware Reference Selection for
  Ad-Hoc Microphone Arrays", and renamed the ladder to
  MP-SENet -> mMP-SENet -> mMP-SENet+MS (MS = microphone selection).
→ Interpretation: one canonical name per entity, derived from the base
  method (MP-SENet), and a title that decomposes into the two
  contributions instead of an opaque acronym.
→ Fix: pick one naming scheme and propagate it through abstract, intro,
  tables, and captions.
```

```
[ES | 2026] ABSTRACT-FLAT + MECHANISM-VAGUE (SHOULD-FIX):
  Before: "We propose QRSE, a quality-aware reference-selection model that
  integrates a lightweight router supervised by a quality-fidelity
  criterion with a magnitude-phase enhancer backbone."
→ Supervisor action: split into enumerated contributions stating the
  mechanism: "First, ... we extend MP-SENet ... by adding a
  microphone-axis Transformer ... Second, ... we use quality and fidelity
  scores ... to supervise an utterance-level microphone selector."
→ Interpretation: enumerate contributions ("First / Second") aligned to
  the title, and say HOW each works, not only what it is.
→ Fix: one numbered clause per contribution, each naming its mechanism.
```

```
[ES | 2026] NO-NUMBERS / ladder naming (SHOULD-FIX):
  Before: numbers reported around "CTF backbone" and "router", names that
  differ from the abstract's own "QRSE".
→ Supervisor action: the closing sentence ties numbers to the contribution
  names: "MP-SENet, mMP-SENet, and mMP-SENet with microphone selection
  (MS) achieve PESQ scores of 3.27, 3.86, and 3.97, respectively."
→ Interpretation: the quantitative ladder must use the same names as the
  contributions, forming a clean ablation (base -> +multichannel -> +MS).
→ Fix: rename table rows and abstract numbers to one shared ladder.
```

```
[ES | 2026] ORDER-MISMATCH (SHOULD-FIX):
  Before: introduction lists the router as contribution (1) and the
  backbone as (2); the title also foregrounds reference selection.
→ Supervisor action: title, abstract, and intro all lead with the
  multi-channel backbone extension (the larger 3.27 -> 3.86 gain), with
  reference selection second.
→ Interpretation: contribution order must agree across title, abstract,
  intro list, and method subsections.
→ Fix: reorder so the foregrounded contribution is consistent everywhere.
```

---

## Source: CUHK MS-SB-CQT paper (positive reference, no defect)

A paper that passes all seven checks. Used as the positive target, not a
defect. Full annotation in `../../../examples/cuhk-good-paper-analysis.md`.

```
[reference | n/a] PASS:
  Title "Multi-Scale Sub-Band Constant-Q Transform Discriminator for
  High-Fidelity Vocoder" decomposes into Multi-Scale, Sub-Band, CQT, and
  Discriminator-for-Vocoder. Each phrase is named in the abstract,
  motivated in a dedicated intro paragraph, and expanded in a method
  subsection (2.1 CQT, 2.2 Multi-Scale, 2.3 Sub-Band, 2.4 Integration),
  in the same order, with no orphan subsection and no gap.
→ Use as the shape a clean paper should match.
```
