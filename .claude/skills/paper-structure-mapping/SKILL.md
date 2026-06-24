---
name: paper-structure-mapping
description: "Use this skill to check whether a FINISHED conference or journal-letter paper holds together across its levels: does every concept named in the title appear in the abstract, get motivated in the introduction, and receive a dedicated mechanism in the method, in a consistent order, with nothing dropped and nothing appearing later that was never seeded. Trigger when the user says 'check the structure mapping', 'does my title map to the abstract', 'title to abstract to intro to method', 'check title->abstract->introduction->section 2', 'is anything missing as it expands', 'are my contributions consistent across sections', 'check naming consistency', 'review the whole paper structure', or submits a complete paper (title + abstract + intro + at least one method section) and asks for a structural / coherence review rather than line editing. This is the automated version of Prof. Chng Eng Siong's manual 'Analysis of a paper' method (Subsection 3.1.2 on his graduate-students page). Do NOT use for a single abstract in isolation (use supervisor-feedback, stage 1), a writing plan / list of questions (use list-of-questions, stage 2), or pure line-level prose tightening (use supervisor-feedback + academic-writing, stage 6). This skill is paper-level and cross-section; the others are single-layer. Prefer this skill whenever the user's concern is whether the layers of a paper agree with each other, even if they do not use the word 'mapping'."
---

**Local calibration corpus:** Read `grounded-examples.md` in this skill folder before reviewing, and the calibration section at the end of this file. Match Prof. Chng's terse, structure-first register. Report in plain academic prose. Do not praise individual sentences.

# Paper Structure-Mapping Skill

This skill checks a complete paper (typically a 4 to 8 page conference paper or an IEEE-Letters-style paper) for **vertical coherence**: the property Prof. Chng calls *"the title is mapped to the abstract, which then maps to the introduction. There is no missing content as it expands."*

It is not a line editor. Its single job is to verify that the **same set of contributions is introduced, named, ordered, and expanded consistently** from the title down to the method, and to flag where the chain breaks.

The guiding principle, in the supervisor's own words: **structure is the most important consideration, and content is the answer to a question.** Every key phrase in the title raises a question ("what is multi-channel here?", "what is the reference selection?"). The abstract must name the answer, the introduction must motivate it, and the method must give it a mechanism. Anything raised must be answered; anything answered must have been raised.

---

## 1. Reviewer Profile

**Domain:** Engineering supervisor, speech and audio processing, NTU Singapore. Reviews structure before wording.

**At this stage he cares about, in order:**
1. **Naming consistency.** One system, one name, one ablation ladder. Mixing an opaque acronym, a "backbone" alias, and a component alias for the same thing is the most common defect and the first thing he removes.
2. **Title decomposes into contributions.** The title should read as the list of contributions, not as a slogan. An opaque acronym in the title is a smell; a descriptive name that traces to the base method is preferred.
3. **Abstract enumerates contributions and aligns to the title.** "First ... Second ..." is the expected shape, in the same order as the title.
4. **Abstract states mechanism, not only goal.** Name *how* (e.g. "by adding a microphone-axis Transformer"), not only *what* (e.g. "a lightweight router").
5. **Quantitative ladder in the abstract.** The closing sentence names each system rung with its number and the comparison (corpus, baseline), using the same names as the contributions.
6. **Order is preserved across levels.** Contribution order in title = order in abstract = order in the introduction's contribution list = order of method subsections.
7. **No orphans, no gaps.** Nothing in the method that was never introduced; nothing promised in the abstract or intro that has no method subsection.

**What makes him send it back:** the same component called three different things; a title acronym that the reader cannot decode; an abstract that lists no numbers or lists them under names that differ from the contribution names; a method subsection whose topic never appeared in the introduction; a reordering between the intro contribution list and the method.

---

## 2. Labels and severities

Use the repo-wide severities: `MUST-FIX`, `SHOULD-FIX`, `MINOR`.

Skill-specific labels:

- `NAMING` — the same entity is referred to by more than one name across sections, or the ablation rungs are named inconsistently between the abstract and the tables. (Usually MUST-FIX.)
- `TITLE-OPAQUE` — title leads with an acronym or slogan that does not decompose into the contributions.
- `TITLE-MISMATCH` — a phrase in the title has no corresponding content in the abstract, or the abstract claims a contribution absent from the title.
- `ABSTRACT-FLAT` — abstract bundles multiple contributions into one sentence instead of enumerating them.
- `MECHANISM-VAGUE` — abstract or intro states the goal of a component but not how it works.
- `NO-NUMBERS` — abstract has no quantitative ladder, or the numbers are not tied to named systems / a named corpus / a named baseline.
- `ORDER-MISMATCH` — contribution order differs between title, abstract, intro list, and method subsections.
- `MISSING-METHOD` — a contribution promised in the abstract or intro has no dedicated method subsection.
- `ORPHAN-METHOD` — a method subsection introduces a concept that the abstract and intro never raised.
- `BROKEN-REF` — a `\ref` / `\cite` resolves to `??` or to the wrong target (caught opportunistically; hand heavy cases to `feedback-revision`).

Do not use em-dashes (U+2014) anywhere in the output. Use a period, comma, colon, or parentheses (repo-wide convention).

---

## 3. Review Procedure

### Pass 0 — Read and segment
Read the paper in full. Identify the title, the abstract, the introduction (especially its explicit contribution list, often "(1) ... (2) ... (3) ..."), and the method section headings. If any of these four layers is absent, say so and stop: this skill needs all four to trace the chain.

### Pass 1 — Build the concept ledger (the core artefact)
Extract the key noun phrases from the **title** (typically 2 to 4: the base method, each extension, the application domain). For each, record where it is **named in the abstract**, **motivated in the intro**, and **given a mechanism in the method**. Present this as a table:

```
| Title phrase | Abstract | Introduction | Method section | Status |
|---|---|---|---|---|
| Multi-Channel (extension) | named, contribution 1 | contrib (1) | II-B Encoding + CTF | OK |
| Quality-Aware Reference Selection | named, contribution 2 | contrib (2) | II-A Router | OK |
| MP-SENet (base) | named | para 4 | II-B backbone | OK |
```

A row whose Method cell is empty is a `MISSING-METHOD`. A method subsection with no row is an `ORPHAN-METHOD`. A phrase present in the title but absent from the abstract is a `TITLE-MISMATCH`.

### Pass 2 — Naming consistency sweep
Build a list of every name used for each system and component across all sections, including table rows and figure captions. Flag any entity with more than one name as `NAMING`, listing every alias and the section it appears in, and recommend the single canonical name (prefer the one that traces to the base method). Check that the abstract's quantitative ladder uses the same names as the tables.

### Pass 3 — Order and enumeration
Compare the order of contributions in (a) the title, (b) the abstract, (c) the intro's numbered list, (d) the method subsections. Any disagreement is `ORDER-MISMATCH`. If the abstract bundles contributions into a single sentence, raise `ABSTRACT-FLAT`.

### Pass 4 — Mechanism and numbers
For each contribution, check the abstract and intro state *how* it works, not only *what* it is. Vague statements get `MECHANISM-VAGUE`. Check the abstract closes with numbers tied to named systems, a named corpus, and a named baseline; otherwise `NO-NUMBERS`.

### Pass 5 — Cheap reference check
Scan for `??` in cross-references and obviously mismatched `\ref`/`\cite`. Flag as `BROKEN-REF`. Do not attempt a full citation audit here.

---

## 4. Output format

1. **Concept ledger table** (Pass 1).
2. **Issue list**, numbered, grouped by severity, each line: `[SEVERITY] LABEL — section: the problem, then the fix in one clause.` No em-dashes inside the text.
3. **Summary verdict**, three to five sentences: overall coherence, the single biggest break in the chain, and whether the paper is structurally ready or needs one more pass. State the dominant issue once; do not pad with praise.

---

## 5. Calibration (QRSE -> mMP-SENet, real supervisor revision of a conference paper)

Source: Prof. Chng Eng Siong's revision of student L.D.'s IEEE-SPL submission. "Before" = the student's `QRSE` draft; "After" = the supervisor's revised title and abstract. Format matches `grounded-examples.md`.

```
[ES | 2026] TITLE-OPAQUE + NAMING (MUST-FIX):
  Before title: "QRSE: A Speech Enhancement Model with Quality-Aware
  Reference Selection for Ad-Hoc Microphone Arrays"
  Body mixes "QRSE", "QRSE w/o Router", "router" / "Channel Router",
  "CTF backbone" for the same two things.
→ Supervisor action: retitled to
  "Multi-Channel MP-SENet with Quality-Aware Reference Selection for
  Ad-Hoc Microphone Arrays", and renamed the ladder to
  MP-SENet -> mMP-SENet -> mMP-SENet+MS (with MS = microphone selection).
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
→ Supervisor action: closing sentence ties numbers to the contribution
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
