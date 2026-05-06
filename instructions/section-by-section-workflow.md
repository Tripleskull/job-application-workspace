# Section-by-Section Revision Workflow

Use this workflow after the first draft exists and the main structure is
acceptable.

The goal is to iterate on one block at a time, edit `main.tex` directly,
and recompile only when it actually adds information.

## Editor and toolchain

- Editing happens in your editor of choice, on the local files in the
  application folder.
- Compilation is **local** via `latexmk -pdf` (MiKTeX or similar). See
  `AGENTS.md` → Compilation policy for the exact command and the
  "when to compile" rule.
- Do not return copy-paste replacement blocks unless the user explicitly
  asks for one.

## Core principle

After the first draft is in place:

- freeze the overall structure
- revise one section at a time
- edit `main.tex` directly — do not rewrite the whole file unless asked
- make content decisions explicit and keep them in `notes/editorial-decisions.md`

## Working mode for each round

For each revision round, the user typically provides:

1. the section name
2. the editing goal

Example:

- section: `Profile`
- goal: `less generic, closer to the role, more analysis-first`

Default response:

- edit the relevant block in `main.tex` directly
- if useful, briefly mention the change you made
- flag any claim that needs verification
- do not recompile after every wording tweak — batch changes and compile
  when the section is settled, when the user asks, or before the final
  review

If the user is unsure about direction, offer one or two short alternatives
in chat first, then edit once they choose.

## Default revision order for CV

1. subtitle / headline
2. profile
3. target block
4. main experience entries
5. sidebar professional skills
6. sidebar technical skills
7. optional sections, only if still needed

## Default revision order for cover letter

1. opening motivation
2. technical proof paragraph
3. proof bullets
4. communication / collaboration paragraph
5. closing

## When to compile during revision

Follow `AGENTS.md` → Compilation policy. In practice during
section-by-section work:

- compile after the first complete pass through all sections
- compile after a structural change (added/removed section, layout edit, image swap, new package)
- compile when the user asks to see the rendered result
- compile before running the final PDF review workflow

Skip the compile after small wording tweaks within an already-stable section.

## Decision log

Keep a small decision log in `notes/editorial-decisions.md` so the same
content choices do not need to be rediscovered.

Examples:

- analysis first, communication second
- no direct claim of [Tool X]
- include [specific evidence]
- no extra teaching section

## Good prompts for this mode

- `Rewrite only the profile in main.tex. Make it less generic and more
  aligned with [keywords from the ad].`
- `Tighten the target block.`
- `Rewrite the project bullets so they sound more concrete and less broad.`
- `Shorten the technical skills section without losing relevance to the job ad.`
- `Compile and show me the PDF.`

## What to avoid

- editing multiple strategic sections at once when the direction is still unclear
- introducing new claims while also changing tone and structure
- trying to solve layout and wording at the same time
- compiling after every small text change

## Practical rule

If the issue is about **fit**, edit:

- profile
- target
- experience bullets

If the issue is about **space**, edit:

- profile first
- then skills lists
- then optional sections

If the issue is about **credibility**, edit:

- concrete bullets
- proof points
- tool claims

## Copy-paste mode (legacy / opt-in)

If the user explicitly says they want a copy-paste block instead of a
local edit (e.g. "give me just the replacement text" or "don't touch the
file"), respect that for the round and return the block without editing
`main.tex`.

## When the wording is settled

Once the section-by-section work is done and the PDFs compile cleanly,
switch to `instructions/final-pdf-review-workflow.md` for the structured
submission check against the rendered PDFs and the job ad.
