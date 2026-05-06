# Job Application Workspace

A repeatable workflow for producing tailored CVs and cover letters in
LaTeX, organised one folder per application. Designed to work well with an
AI coding assistant (Claude Code, Codex, Cursor, Aider — anything that
reads `AGENTS.md`) but usable on its own.

This is a **template** — clone it, fill in your own profile, and start
generating applications.

![Sample CV preview](docs/sample-cv-preview.png)

> *The included sample renders to a 2-page CV like the one above
> (Bubble CV layout). Two alternative layouts are also shipped — see
> [CV layouts](#cv-layouts).*

## What problem this solves

Applying for jobs at any volume produces three recurring frictions:

1. **Drift between applications** — each one starts with copy-pasting the
   last one and forgetting which claims were tailored.
2. **No accountability for facts** — bullet points get reused even when
   they're slightly wrong for the new role.
3. **The tailoring decision happens too late** — the angle gets chosen
   *while* writing rather than before.

This workspace solves them by:

- **One folder per application**, fully self-contained (you can zip it
  years later and recompile).
- **A master profile** as the source of truth — applications cite from
  it, not from each other.
- **A required pre-build interview** that forces the angle to be picked
  *before* drafting starts.

## Workflow at a glance

```
read ad → pre-build interview → scaffold folder → tailor → compile → final review → submit
```

Each step has a written rule:

| Step | Document | Why it exists |
|---|---|---|
| Pre-build | [`instructions/pre-build-workflow.md`](instructions/pre-build-workflow.md) | Force the angle before drafting |
| Scaffold | [`instructions/new-application.md`](instructions/new-application.md) | Standard folder layout, one command |
| Tailor | [`instructions/section-by-section-workflow.md`](instructions/section-by-section-workflow.md) | One section at a time, edit `.tex` directly |
| Review | [`instructions/final-pdf-review-workflow.md`](instructions/final-pdf-review-workflow.md) | Read the *rendered* PDF, not just the source |

The shared rules (compile only at four moments, public repos only,
the chosen layout is canonical for the application, etc.) live in
[`AGENTS.md`](AGENTS.md). An AI assistant should read that first.

## Getting started

1. **Clone or copy this folder** to wherever you want your applications to live.

2. **Fill in your profile** in `data/source-material/profile/master-profile.md`.
   This is the source of truth for facts about you that get reused
   across applications.

3. **(Optional) Update the track catalog.** The nine tracks shipped in
   `catalog/angles.md` are *examples* (backend, frontend, platform, data
   engineering, data analytics, ML, data science, communicator, general).
   Edit them to match your own career.

4. **(Optional) Replace the placeholder avatar.**
   `templates/cv/resources/avatar.png` is a generic silhouette. Drop in
   your own square photo with the same name, or remove the `[avatar]`
   argument in your CV's `\begin{cv}[...]` line if you don't want a photo.

5. **Try the sample.** Compile the worked example to confirm your
   toolchain works:

   ```bash
   cd data/applications/2026/2026-04-15_Acme-Corp_Junior-Data-Engineer/cv
   latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
   ```

6. **Read [`AGENTS.md`](AGENTS.md)** (5 minutes) so you understand the
   operating model.

7. **Save the job ad** somewhere you can point to (a `.txt` file works).
   The pre-build interview reads it.

8. **Run the pre-build interview *before* scaffolding.** This is the
   safety mechanism that keeps applications from drifting into generic
   filler. Have your AI assistant follow
   [`instructions/pre-build-workflow.md`](instructions/pre-build-workflow.md)
   and summarise back to you:

   - **Role + language + track** (which of the nine track angles fits)
   - **Angle** — the single sentence you're selling against this ad
   - **Proof points** — three to five concrete claims, each cited from
     `master-profile.md`
   - **Accepted gaps** — requirements you can't meet, and how you'll
     handle them
   - **Constraints** — length, format, deadlines, anything ad-specific
   - **Build mode** — full tailored build, light edit, or pre-build case
     park

   Only after you've signed off on that summary should you move to
   step 9. Skipping this produces applications that look identical to
   every other one in the stack.

9. **Scaffold the application folder.** Pick the script that matches
   your shell:

   ```powershell
   # Windows / PowerShell
   .\scripts\new-application.ps1 `
     -Company "ExampleCo" `
     -Role "Senior Backend Engineer" `
     -Language en `
     -Track backend-engineering
   ```

   ```bash
   # macOS / Linux / WSL
   ./scripts/new-application.sh \
     --company "ExampleCo" \
     --role "Senior Backend Engineer" \
     --language en \
     --track backend-engineering
   ```

   The `ExampleCo` / `Senior Backend Engineer` arguments above are
   placeholders — substitute the real company and role from your job
   ad. The bundled `Acme Corp / Junior Data Engineer` folder under
   `data/applications/2026/` is a worked sample to read, not one to
   re-run.

## Requirements

- **A full TeX distribution** that ships `latexmk` and `pdflatex`.
  Tested with MiKTeX on Windows; TeX Live on macOS / Linux works too.
  The default CV uses `bubblecv.sty` (included). The default cover
  letter uses `article` + `geometry` + `parskip` + `hyperref` (plus
  `babel` in the Danish version). The alternative layouts add
  `enumitem` + `titlesec` (`minimal`) or the `moderncv` package
  (`moderncv` CV and letter) — both ship with a full MiKTeX or TeX
  Live install but may be missing from minimal schemes.
- **PowerShell** *or* **bash** for the scaffolding script — pick the
  one that matches your shell (`new-application.ps1` for Windows,
  `new-application.sh` for macOS / Linux / WSL).
- **An editor of your choice.** VS Code with the LaTeX Workshop
  extension is what this workspace was originally built for, but
  anything works.

## CV layouts

Three layouts are shipped — pick whichever you prefer. The default is
Bubble CV (sidebar with skills/languages, designed look). Alternatives
live in `templates/alternatives/`:

| Layout | Best for | Preview |
|---|---|---|
| **Bubble CV** (default) | Designed look, sidebar, photo, applications in design-aware industries | [PDF](docs/previews/cv-bubblecv.pdf) |
| **moderncv** | Academic, traditional industries (finance, gov), conservative recruiters | [PDF](docs/previews/cv-moderncv.pdf) |
| **minimal** | Senior engineers, FAANG, infra-heavy roles, candidates who want zero design overhead | [PDF](docs/previews/cv-minimal.pdf) |

See `templates/alternatives/README.md` for how to switch a single
application to an alternative or make one your default.

## Cover-letter styles

Three styles are shipped. The default pairs visually with any CV layout;
the two alternatives live in `templates/cover-letter/alternatives/`:

| Style | Best for | Preview |
|---|---|---|
| **Default** (article-class) | Tech, startups, design-aware industries — pairs with any CV | [PDF](docs/previews/cover-letter-default.pdf) |
| **moderncv-letter** | Anyone using the moderncv CV — keeps sender/recipient blocks visually consistent | [PDF](docs/previews/cover-letter-moderncv.pdf) |
| **formal-block** | Banking, law, government, regulated industries — signals restraint and convention | [PDF](docs/previews/cover-letter-formal-block.pdf) |

See `templates/cover-letter/alternatives/README.md` for how to switch a
single application to an alternative or make one your default.

## Folder overview

```
templates/      Canonical CV and cover-letter LaTeX baselines (EN + DA)
  alternatives/             Two extra CV layouts (moderncv, minimal)
  cover-letter/alternatives/ Two extra cover-letter styles (moderncv-letter, formal-block)
catalog/        Track angles — pick one per application; drives emphasis
instructions/   Workflow docs (pre-build, new application, revision, review)
scripts/        new-application.ps1 / new-application.sh — scaffolding
data/           Your stuff
  applications/    One folder per application, self-contained
  source-material/ Profile facts, credentials, project notes, case context
docs/           README assets and layout-preview PDFs
AGENTS.md       Operating model for an AI coding assistant
README.md       This file
LICENSE         MIT — see file for details
```

## Non-goals

This workspace is **not**:

- **A job board scraper or application tracker.** No company/recruiter
  database, no application status pipeline, no CRM. Use a spreadsheet,
  Notion, Huntr, or Teal for that.
- **An AI-generated content factory.** The agent is meant to *assist*
  with tailoring, not to invent claims, metrics, or experience. Every
  rule in `AGENTS.md` exists to prevent that failure mode.
- **A general-purpose CV builder.** It's opinionated: LaTeX only,
  one-folder-per-application only, file-based source-of-truth only.
  If you want a click-to-fill webapp, use Reactive Resume, FlowCV, or
  the LinkedIn export.
- **A multi-author / team tool.** It's designed for one person's
  applications. There's no permission model or merge workflow.
- **An auto-submission tool.** It produces PDFs. You submit them.

## Why this structure exists

A few choices that look strange at first but pay off:

- **Application folders are self-contained** (sty + resources copied in,
  not symlinked) so each one stays compile-ready years later, even after
  you change the templates.
- **The pre-build interview is mandatory.** Skipping it produces generic
  applications that look identical to every other one in the stack.
- **Compilation only happens at four moments.** Compiling on every
  wording tweak burns time and produces noisy intermediate files. See
  `AGENTS.md` → Compilation policy.
- **`exports/` filenames include the full name** because recruiters
  typically save attachments with the original filename.

## License

MIT — see [`LICENSE`](LICENSE). `templates/cv/bubblecv.sty` carries its
own upstream license; see `templates/cv/LICENSE` if present, or the
[Bubble CV upstream](https://github.com/dorienh/bubblecv).
