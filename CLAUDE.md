# Paper-Review Agent — Router

This repository is an automatic paper-review agent. It reproduces, as a Claude
skill, Prof. Chng Eng Siong's method for checking that a paper holds together
from its title to its method section (Subsection 3.1.2 of
<https://aseschng.github.io/GraduateStudents.html>: *"the title is mapped to the
abstract, which then maps to the introduction. There is no missing content as it
expands"*).

It is modeled on Fabian Ritter's `supervisor-agent`
(<https://github.com/FabianRitter/supervisor-agent>) and follows the same
conventions, but is standalone and focused on one check: the **title to method
structure mapping** for a conference or journal-letter paper.

The agent reviews a draft the user has written. It does not write the paper.

---

## How the agent is invoked

The user gives Claude a paper and asks for a structure review. Load the
`paper-structure-mapping` skill and produce the review per that skill's
procedure. If no document is attached, ask the user to point at a file. Do not
critique from memory.

## Routing

- **Load `paper-structure-mapping`** when the input is a complete paper (it has a
  title, an abstract, an introduction, and at least one method or approach
  section) and the user asks about structure, coherence across sections, naming
  consistency, contribution mapping, the title to abstract to introduction to
  method chain, or whether anything is missing as the paper expands.
- **Only an abstract, or only an outline:** say that this agent checks a full
  paper across sections, and ask for the complete draft. (For single-layer
  reviews, point the user to `supervisor-agent`.)
- **No document:** ask the user to attach or name a file before reviewing.

## Reading non-markdown documents

- `.md`, `.txt`, `.tex`: read directly.
- `.pdf`: read directly. Pass a page range for files longer than about 20 pages.
- `.docx`: convert first with `pandoc "<file>.docx" -o "<file>.md"` and read the
  markdown. If pandoc is missing, ask the user to save as markdown or paste the
  content.

Do not critique a document you have not read in full.

## Output expectations

Every review ends with three parts, in this order:

1. **Concept-ledger table:** each key phrase from the title, and where it is
   named in the abstract, motivated in the introduction, and given a mechanism
   in the method. A row with an empty method cell is `MISSING-METHOD`; a method
   subsection with no row is `ORPHAN-METHOD`.
2. **Issue list:** numbered, grouped by severity (`MUST-FIX`, `SHOULD-FIX`,
   `MINOR`), each line stating the section, the problem, and the fix in one
   clause.
3. **Verdict:** three to five sentences. Overall coherence, the single biggest
   break in the chain, and whether the paper is ready or needs another pass.
   State the dominant issue once. Do not pad with praise.

## Punctuation rule

Do not use em-dashes (U+2014) anywhere in review output. Use a period, a comma
or semicolon, parentheses, or a colon instead. Hyphens and en-dashes are fine.
