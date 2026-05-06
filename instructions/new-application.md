# New Application

Use this when you want to start a fresh application from the workspace,
**after** the pre-build interview is complete (see
`instructions/pre-build-workflow.md`).

This document covers three things:

1. how to scaffold the folder (script or manual)
2. the canonical folder layout
3. document-level guidance for the CV and cover letter

---

## 1. Scaffolding

The scaffolding scripts create a new application folder in the standard
format and copy the templates in.

```
data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/
```

They also:

- create the standard subfolders
- copy the selected EN or DA CV baseline
- copy the selected EN or DA cover-letter baseline
- copy `bubblecv.sty` and the CV `resources/` folder so the CV stays
  self-contained
- create starter notes and metadata files
- optionally copy a job-ad source file into `job-ad/`

### Windows / PowerShell

```powershell
.\scripts\new-application.ps1 `
  -Company "ExampleCo" `
  -Role "Senior Backend Engineer" `
  -Language en `
  -Track general `
  -Date 2026-04-22 `
  -JobAdPath "C:\path\to\job-ad.txt"
```

### macOS / Linux / WSL

```bash
./scripts/new-application.sh \
  --company "ExampleCo" \
  --role "Senior Backend Engineer" \
  --language en \
  --track general \
  --date 2026-04-22 \
  --job-ad-path /tmp/ad.txt
```

### Parameter values

- `language`: `en` or `da` as shipped (extend by adding new baselines).
- `track`: one of the IDs in `catalog/angles.json`. The script's
  validation list is kept in sync with the catalog — adjust both
  together when you add a track.
- `date`: defaults to today, must be `YYYY-MM-DD`.

### Manual scaffolding (no scripts)

If you'd rather do the equivalent steps by hand:

1. Create `data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/` and the
   six subfolders (`job-ad/`, `notes/`, `cv/`, `cover-letter/`,
   `exports/`, `meta/`).
2. Copy `templates/cv/bubblecv.sty` and `templates/cv/resources/` into `cv/`.
3. Copy `templates/cv/baselines/<lang>_main.tex` to `cv/main.tex`.
4. Copy `templates/cover-letter/baselines/<lang>_main.tex` to `cover-letter/main.tex`.
5. Save the job ad in `job-ad/original.txt` or similar.
6. Create `notes/requirements.md`, `notes/tailoring.md`, and
   `meta/application.md` / `meta/application.json` using the same
   structure the scripts write.

### Defaults when information is missing

- date: today in `YYYY-MM-DD`
- language: infer from the job ad if possible, otherwise ask
- track: choose the closest clear track from the catalog, not a hybrid
  label

---

## 2. Folder layout

Each application must live in its own folder:

```
data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/
```

### Required subfolders

- `job-ad/` — raw ad text, posting notes, or screenshots converted to text.
- `notes/` — working notes, extracted requirements, and tailoring ideas.
- `cv/` — tailored Bubble CV for this application.
- `cover-letter/` — tailored cover letter for this application.
- `exports/` — compiled PDFs and any final files actually submitted.
- `meta/` — structured notes about language, track, status, and evidence used.

### Recommended files

- `job-ad/original.txt`
- `notes/requirements.md`
- `notes/tailoring.md`
- `cv/main.tex`
- `cover-letter/main.tex`
- `meta/application.md`
- `meta/application.json`

### Why self-contained

`bubblecv.sty` and `resources/` are **copied** into each application's
`cv/` folder, not symlinked or referenced from a global path. This means
`latexmk` works directly from `cv/` without any `TEXINPUTS` setup, and
each application stays portable — you can zip it and hand it to a
collaborator.

### Metadata to record

- date
- company
- role title
- language
- track
- status
- main evidence used
- notes about public-repository material if relevant

### Track values

Use one of the values defined in `catalog/angles.md` /
`catalog/angles.json`. The set is intentionally finite — adjust the
catalog itself if you need to introduce a new track.

### Language values

The shipped baselines cover `en` and `da`. Add a new language by
adding `templates/cv/baselines/<code>_main.tex` and
`templates/cover-letter/baselines/<code>_main.tex` and extending the
language validation list in **both** scaffolding scripts
(`new-application.ps1` `[ValidateSet(...)]` and `new-application.sh`
`case` block).

---

## 3. Document guidance

### CV

- Preserve the structure and visual language of the chosen layout
  (Bubble CV by default; moderncv or minimal if selected in the
  pre-build interview). Don't restructure mid-build.
- Prefer clear evidence and role fit over keyword stuffing.
- Adjust the target section, profile, skills emphasis, and optional
  sections based on the chosen track.
- Use the catalog to decide whether to include optional sections such as
  achievements, leadership, projects, certifications, or domain
  motivation.

### Cover letter

- Keep the letter visually simple.
- Keep the structure easy to edit and reuse.
- Match the language and tone to the job ad.
- Prefer concrete motivation and evidence over generic enthusiasm.

A reasonable default body structure:

1. Motivation for the role and what the work involves.
2. Technical or analytical proof.
3. Exactly two proof bullets unless there is a reason to change that.
4. Communication, collaboration, or stakeholder proof.
5. Closing invitation to a conversation.

### Output expectations

For each application, aim to leave behind:

- a tailored CV LaTeX file (`cv/main.tex`)
- a tailored cover-letter LaTeX file (`cover-letter/main.tex`)
- the job ad text (`job-ad/`)
- notes on the chosen angle (`notes/`)
- clear metadata about language, track, and source material used (`meta/`)

---

## Recommended end-to-end agent workflow

When the user asks for a new application, the default routine is:

1. Read the job ad.
2. Run `instructions/pre-build-workflow.md` (interview mode).
3. Confirm date, company, role, language, track, main proof points and
   accepted gaps.
4. Run the scaffolding script (or do it manually).
5. Put the job ad into `job-ad/`.
6. Use `notes/requirements.md` and `notes/tailoring.md` to define the
   angle from the interview summary.
7. Tailor `cv/main.tex` and `cover-letter/main.tex` directly.
8. Compile locally with `latexmk -pdf` (see `AGENTS.md` → Compilation
   policy) and copy the resulting PDFs to `exports/` with full-name
   filenames.
9. Run `instructions/final-pdf-review-workflow.md` on the exported PDFs
   before submission.
