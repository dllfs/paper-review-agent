# Paper-Review Agent

An automatic review agent that checks whether a conference or journal-letter
paper holds together from its title down to its method section, using
Prof. Chng Eng Siong's structure method:

> *"the title is mapped to the abstract, which then maps to the introduction.
> There is no missing content as it expands."*
> (Subsection 3.1.2, <https://aseschng.github.io/GraduateStudents.html>)

It is a single Claude skill packaged as a standalone Claude Code project, built
in the same shape as Fabian Ritter's `supervisor-agent`
(<https://github.com/FabianRitter/supervisor-agent>) so it is familiar to read.
This agent is focused on one thing: the **title to method structure mapping**.

The agent reviews a draft you have already written. It does not write the paper.

---

## What it checks

1. **Naming consistency.** One entity, one name. One ablation ladder, named the
   same way in the abstract and in the tables.
2. **Title decomposes into contributions**, not a slogan or an opaque acronym.
3. **Abstract enumerates contributions** ("First ... Second ...") in title order.
4. **Abstract states the mechanism**, not only the goal.
5. **Abstract ends with a quantitative ladder** tied to named systems, a named
   corpus, and a named baseline.
6. **Order is preserved** across title, abstract, intro list, and method.
7. **No orphan, no gap**: nothing in the method the intro never raised, nothing
   promised that has no method subsection.

Each item is defined and calibrated in
`.claude/skills/paper-structure-mapping/SKILL.md` and
`.claude/skills/paper-structure-mapping/grounded-examples.md`.

---

## Quick start (interactive)

Install Claude Code (<https://docs.claude.com/claude-code>), then:

```
git clone https://github.com/<your-username>/paper-review-agent
claude --dangerously-skip-permissions --add-dir paper-review-agent
> review the structure of main.pdf
```

Keep your paper (`.pdf`, `.tex`, `.md`, or `.docx`) in the directory you launch
from, or add it with another `--add-dir`.

## One command (headless, optional)

```
./run-review.sh main.pdf review.md
```

Writes the review to `review.md`. Requires the Claude Code CLI.

## What you get

A concept-ledger table (where each title phrase appears across the paper), an
issue list ordered by `MUST-FIX` / `SHOULD-FIX` / `MINOR`, and a short verdict.

---

## See it work

- `examples/cuhk-good-paper-analysis.md` shows the method on a paper that passes
  all seven checks (the CUHK MS-SB-CQT paper).
- `examples/qrse-to-mmpsenet-revision.md` is a real before/after (a supervisor's
  revision of an IEEE-SPL submission) that the agent is calibrated on.

---

## Responsible use of generative AI

This agent reviews and critiques; the contribution and content are the author's.
NTU students and researchers must follow the university policy on generative AI
in research: <https://www.ntu.edu.sg/research/resources/use-of-gai-in-research>.
Disclose AI use beyond spelling and grammar in the Statement of Originality; AI
cannot be an author; verify every suggestion against your own understanding; do
not upload confidential or unpublished data to external platforms; and if a
journal or committee imposes stricter rules, follow those.

## Acknowledgements

- **Prof. Chng Eng Siong** (NTU): the title to method mapping method.
- **Fabian Ritter Gutierrez**: `supervisor-agent`, whose conventions this mirrors.
- **Aaron Kwok**: the six-step thesis-writing tutorial
  (<https://github.com/cyaaronk/thesis_writing_tutorial>).
