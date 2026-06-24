# Case Study: QRSE to mMP-SENet (a real supervisor revision)

This is the same method applied as a revision. "Before" is the student's `QRSE`
draft. "After" is the supervisor's revised title and abstract for the IEEE-SPL
submission. Each change maps to one checklist item, which is why this case is
the calibration corpus for the automated skill.

---

## Title

| | |
|---|---|
| **Before** | QRSE: A Speech Enhancement Model with Quality-Aware Reference Selection for Ad-Hoc Microphone Arrays |
| **After** | Multi-Channel MP-SENet with Quality-Aware Reference Selection for Ad-Hoc Microphone Arrays |

The opaque acronym is gone. The new title traces to the base method (MP-SENet)
and decomposes into the two contributions: a multi-channel extension, and
quality-aware reference selection. (Checklist items 1 and 2.)

## Abstract

| | |
|---|---|
| **Before** | "We propose QRSE, a quality-aware reference-selection model that integrates a lightweight router supervised by a quality-fidelity criterion with a magnitude-phase enhancer backbone." |
| **After** | "First, ... we extend MP-SENet from a single-channel enhancement model to a multi-channel model, referred to as mMP-SENet, by adding a microphone-axis Transformer. ... Second, ... we use quality and fidelity scores ... to supervise an utterance-level microphone selector." |

Flat single sentence became two enumerated contributions in title order, each
stating its mechanism (microphone-axis Transformer; quality and fidelity scores
supervising a selector). (Checklist items 3 and 4.)

## Quantitative ladder

| | |
|---|---|
| **Before** | numbers reported around "CTF backbone" and "router", names that differ from the abstract's "QRSE" |
| **After** | "MP-SENet, mMP-SENet, and mMP-SENet with microphone selection (MS) achieve PESQ scores of 3.27, 3.86, and 3.97, respectively." |

The closing numbers now sit on one named ladder (base, +multichannel, +MS) that
matches the contributions. (Checklist item 5.)

## Order

The introduction's contribution list was reordered so the multi-channel backbone
(the larger 3.27 to 3.86 gain) comes first, matching the new title order, with
reference selection second. (Checklist item 6.)

---

## The dominant issue: one entity, three names

The single largest defect was naming. The same two things were called, across
the draft and its tables:

- the system: **QRSE** / **QRSE w/o Router** / **CTF backbone**
- the selector: **router** / **Channel Router** / **microphone selector (MS)**

The fix is one canonical ladder propagated everywhere (abstract, intro, tables,
captions): **MP-SENet to mMP-SENet to mMP-SENet+MS**. This is checklist item 1
and the first thing the automated skill flags.

---

## Concept ledger (target state, after revision)

| Title phrase | Abstract | Introduction | Method | Status |
|---|---|---|---|---|
| Multi-Channel (mMP-SENet) | contribution 1 | contrib (1) | encoding + CTF blocks | OK |
| Quality-Aware Reference Selection | contribution 2 | contrib (2) | reference router | OK |
| MP-SENet (base) | named | para 4 | enhancer backbone | OK |

---

## A LaTeX defect caught in passing

The pre-revision draft has a broken cross-reference on page 4: *"the averaged
6-microphone subset setting, Table ?? validates ..."*. The `\ref` resolves to
`??`. Fix the label so it points to the reference-selection table before
submission.
