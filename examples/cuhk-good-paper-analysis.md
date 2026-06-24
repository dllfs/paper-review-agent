# Worked Example: the CUHK MS-SB-CQT Paper

Paper: Y. Gu, X. Zhang, L. Xue, Z. Wu, *"Multi-Scale Sub-Band Constant-Q
Transform Discriminator for High-Fidelity Vocoder"* (CUHK-Shenzhen). This is the
paper Prof. Chng annotated by hand as a model of structure. Below is the same
analysis in text form: each unit is tagged with the **question it answers**, and
the title to method trace is laid out at the end.

This paper passes all seven checklist items. Use it as the positive reference.

---

## Title

> Multi-Scale Sub-Band Constant-Q Transform Discriminator for High-Fidelity Vocoder

Decomposes cleanly into the phrases that the rest of the paper expands:

- **Constant-Q Transform (CQT)** : the core idea (a transform with dynamic
  time-frequency resolution).
- **Multi-Scale** : extension 1 (sub-discriminators at several resolutions).
- **Sub-Band** : extension 2 (per-octave processing).
- **Discriminator ... for High-Fidelity Vocoder** : the role and the goal.

The title is the contribution list, not a slogan. No acronym to decode.

---

## Abstract (by question)

1. *What is the field / why care?* GAN-based vocoders are fast and high quality.
2. *What is this study?* It focuses on improving the discriminator. (Maps to
   title: "Discriminator ... Vocoder".)
3. *What is the limitation of existing work?* STFT-based discriminators have a
   fixed time-frequency resolution, which is insufficient for signals such as
   singing voice.
4. *What is the idea?* Use the CQT, which has dynamic resolution across
   frequencies. (Maps to title: "Constant-Q Transform".)
5. *What exactly is proposed?* A Multi-Scale Sub-Band CQT (MS-SB-CQT)
   Discriminator that operates at multiple scales and does sub-band processing
   per octave. (Maps to title: "Multi-Scale" + "Sub-Band" + "CQT" +
   "Discriminator", all named here.)
6. *What is the key finding?* The CQT-based and STFT-based discriminators are
   complementary under joint training.
7. *By how much?* MOS of HiFi-GAN rises from 3.27 to 3.87 (seen singers) and
   from 3.40 to 3.78 (unseen). Numbers, named baseline, named metric.

Shape to copy: context, focus, limitation, idea, proposal naming every title
phrase, finding, numbers.

---

## Introduction (paragraph roles)

- **Para 1** answers *what is the task, what exists, what is its limitation*:
  neural vocoder definition, the families of generative models, why GAN vocoders
  are attractive, and their remaining problems (hissing, loss of detail).
- **Para 2** answers *how do people improve it, and what is the focus*:
  improvements split into generator (SingGAN, BigVGAN) and discriminator
  (MelGAN, HiFi-GAN, Fre-GAN, UniversalMelGAN, Encodec MS-STFT). It narrows
  toward the discriminator.
- **Para 3** answers *what is this paper's focus and the core idea, and why*:
  the study focuses on the discriminator; STFT has a fixed resolution; therefore
  propose a CQT-based discriminator; CQT gives higher frequency resolution at low
  bands (pitch) and higher time resolution at high bands (harmonics).
- **Para 4** answers *what is proposed, item by item, with the key insight*:
  the MS-SB-CQT Discriminator, operating at scales and doing sub-band processing
  per octave, plus the insight that MS-SB-CQT and MS-STFT are complementary.

The four roles match Prof. Chng's margin notes: "existing work, limitations" /
"how to improve, focus" / "focus of paper, takes idea" / "proposed method, list
each, key insight".

---

## Method (Section 2)

- **2.1 The Strengths of CQT** expands the *idea* (Eqs. 1 to 5).
- **2.2 Multi-Scale Sub-Discriminators** expands the title phrase *Multi-Scale*.
- **2.3 Sub-Band Processing Module** expands the title phrase *Sub-Band*.
- **2.4 Integration with GAN-based Vocoder** expands *for ... Vocoder*.

---

## The trace (the concept ledger)

| Title phrase | Abstract | Introduction | Method | Status |
|---|---|---|---|---|
| Constant-Q Transform (idea) | sentence 4 | para 3 | 2.1 | OK |
| Multi-Scale | sentence 5 | para 4 | 2.2 | OK |
| Sub-Band | sentence 5 | para 4 | 2.3 | OK |
| Discriminator for Vocoder | sentences 2, 5 | paras 1 to 2, 4 | 2.4 | OK |

Every title phrase is named in the abstract, motivated in the introduction, and
given a method subsection, in the same order. No orphan subsection, no gap. This
is what "no missing content as it expands" looks like in practice.
