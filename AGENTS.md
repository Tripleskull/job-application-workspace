# AGENTS.md

This file gives an AI coding assistant the operating model for this workspace.
It applies to any agent (Claude Code, Codex, Cursor, Aider, etc.).

## What this workspace is

A personal **job application workspace**, not a software project. It produces
tailored CVs and cover letters in LaTeX, organised one folder per application.
Most "code" here is Markdown instructions, LaTeX templates, and a pair of
scaffolding scripts (PowerShell for Windows, bash for macOS / Linux / WSL).
Work consists of authoring, tailoring, and reviewing documents.

The full operating model is documented in `instructions/`. Treat that folder
as authoritative; this file is just the entry point.

**Environment.** Cross-platform — MiKTeX on Windows, TeX Live on macOS /
Linux / WSL. Two scaffolding scripts ship side-by-side: `new-application.ps1`
(PowerShell) and `new-application.sh` (bash). Use whichever matches the
user's shell; paths in user-facing examples follow that shell's convention.

## Required reading for any non-trivial task

Before acting on user requests in this workspace, read the file(s) that match
the task:

- Any new application → `instructions/pre-build-workflow.md`, then `instructions/new-application.md`
- Section-level revision after a draft exists → `instructions/section-by-section-workflow.md`
- Final review before submission → `instructions/final-pdf-review-workflow.md`
- Track choice and optional sections → `catalog/angles.md` (and `catalog/angles.json`)
- Confirmed facts about the candidate → `data/source-material/profile/master-profile.md`

## The scaffolding scripts

Create a new application folder with the standard layout (subfolders, copied
templates, starter notes, metadata). Two equivalent scripts ship — pick the
one that matches the user's shell:

```powershell
# Windows / PowerShell
.\scripts\new-application.ps1 `
  -Company "Acme Corp" `
  -Role "Junior Data Engineer" `
  -Language en `         # en | da
  -Track general `       # see catalog/angles.md
  -Date 2026-04-22 `     # optional; defaults to today
  -Deadline 2026-05-15 ` # optional; recorded in metadata and ad.md
  -JobAdPath "C:\path\to\ad.txt"   # optional
```

```bash
# macOS / Linux / WSL
./scripts/new-application.sh \
  --company "Acme Corp" \
  --role "Junior Data Engineer" \
  --language en \
  --track general \
  --date 2026-04-22 \
  --deadline 2026-05-15 \
  --job-ad-path "/path/to/ad.txt"
```

Both scripts validate the date and deadline formats, slugify non-ASCII
characters (æ→ae, ø→oe, å→aa, etc.), and refuse to overwrite an existing
folder.
**Do not run them before the pre-build interview is complete** — see below.

Both write into `data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/`.

## Compilation policy

LaTeX is compiled **locally** with MiKTeX (verified: pdflatex + latexmk
available). Editing happens in your editor of choice (VS Code recommended).
The agent can read compiled PDFs directly, so the final-review workflow is
natively achievable.

**Source convention.** Hard-wrap `.tex` paragraphs at ~80–100 characters
(sentence-per-line is fine). Single-line paragraphs render identically but
are unreadable in the editor and produce noisy diffs. Do not insert blank
lines inside a paragraph — that creates a paragraph break in LaTeX.

**Build command** (run from inside the application's `cv/` or `cover-letter/`
folder, where `bubblecv.sty` and `resources/` sit):

```bash
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
```

`bubblecv.sty` uses `inputenc[utf8]` + `fontenc[T1]` — pdflatex, not xelatex.

**Output convention.** After a successful compile, copy the PDF to
`exports/` with the candidate's full name appended (type-first,
dash-separated):

- `cv/main.pdf` → `exports/cv-Firstname-Lastname.pdf`
- `cover-letter/main.pdf` → `exports/cover-letter-Firstname-Lastname.pdf`

Clean intermediates (`.aux`, `.log`, `.fls`, `.fdb_latexmk`, `.out`,
`.synctex.gz`) with `latexmk -C main.tex` when the source folder needs
to be tidy.

**When to compile** — this is the rule that prevents wasted time:

- after the first complete draft of a section/document
- after a structural change (new section, layout edit, package added, image swapped)
- before the final PDF review
- on explicit user request

**Do not** compile after every wording tweak, or autonomously between
revisions when the user is iterating on a single section. Batch wording
changes; compile once at the end.

If MiKTeX prompts to install a missing package on first use, surface the
prompt to the user rather than silently accepting — installs always
require confirmation.

## Architecture: how the pieces fit

```
templates/      → default Bubble CV (.sty + resources) plus simple cover-letter LaTeX, en/da baselines; alternative CV/letter layouts under templates/alternatives/
catalog/        → example track angles (angles.md / angles.json) — drives CV emphasis and optional sections
instructions/   → workflow documents that govern the agent's behaviour in this workspace
scripts/        → new-application.ps1 / new-application.sh (the only automation)
data/
  applications/    → one self-contained folder per application: YYYY/YYYY-MM-DD_Company_Role-Slug/
  source-material/ → shared evidence: profile facts, credentials, projects, academic, context (incl. cases/)
```

Each application folder is **self-contained and compile-ready** —
`bubblecv.sty` and `resources/` are copied in (not symlinked) so `latexmk`
works directly from `cv/` without any global LaTeX search-path setup.
Subfolders are always: `job-ad/`, `notes/`, `cv/`, `cover-letter/`,
`exports/`, `meta/`.

The flow for a new application is: read the ad → run the pre-build
interview → summarise decisions → run the scaffold script
(`new-application.ps1` or `new-application.sh`) → tailor `cv/main.tex`
and `cover-letter/main.tex` → compile → run the final PDF review
against the rendered PDFs.

## Non-negotiable rules

These come from the workflow docs in `instructions/`. They are
easy to violate accidentally:

- **Pre-build interview is mandatory.** Do not create the application folder,
  copy templates, or draft `cv/main.tex` / `cover-letter/main.tex` until the
  interview decisions (angle, proof points, accepted gaps, constraints, build
  mode) are summarised back to the user. If there's no time for the interview,
  use a pre-build case folder under `data/source-material/context/cases/` instead.
- **Never invent facts, tools, employers, metrics, outcomes, or
  responsibilities.** Use placeholders (`[VERIFY]`, `[ADD DETAIL]`,
  `[ADD METRIC]`) when something needs confirmation.
- **Public repositories only.** Never reference, summarise, or use private
  repositories as evidence.
- **The chosen layout is canonical for the application** — once a CV
  layout (Bubble / moderncv / minimal) and cover-letter style are picked
  in the pre-build interview, don't restructure them mid-build.
  Switching layouts after drafting wastes effort and produces
  inconsistent visual output. Cover letters stay visually simple
  regardless of style.
- **Edit `main.tex` directly** in the editor. Section-by-section revision
  is direct local editing — no copy-paste replacement blocks unless the
  user explicitly asks.
- **Final review reads the PDFs**, not just the `.tex` source. Output
  order is fixed: Findings → Important considerations → What is working
  → Submission status (`Ready to send` | `Ready to send with accepted gaps`
  | `Revise before sending`).
- **Language follows the job ad** (`en` or `da` as shipped; add more by
  adding new baselines under `templates/`); track must match one of the
  values in `catalog/angles.md` — no hybrids.
- **Folder name format is strict:** `data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/`.

## Where decisions get recorded

Once an application folder exists, pre-build and tailoring decisions belong in:

- `notes/requirements.md` — extracted requirements and keywords
- `notes/tailoring.md` — chosen angle, proof points, optional sections
- `notes/editorial-decisions.md` — explicit tradeoffs (e.g. "no direct
  Power BI claim", "analysis first, communication second")
- `meta/application.md` and `meta/application.json` — structured metadata
  (date, company, role, language, track, status, evidence)
