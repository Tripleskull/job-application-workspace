# Pre-Build Workflow

Use this workflow before creating a new application folder or drafting the
first CV and cover-letter files.

The purpose is to avoid starting the build too early and to make the first
draft reflect the right angle, tradeoffs and constraints from the
beginning.

There are two modes:

- **Interview mode** — the standard path. The agent runs a short
  interview, summarises the decisions, and then scaffolds the application.
- **Case-workspace mode** — used when the user wants to park context now
  but doesn't have time for the interview yet. A staging folder is
  created under `data/source-material/context/cases/`; no application
  folder is built until the interview happens later.

---

## Interview mode

### Core rule

Before building a new application, the agent must run a short interview
phase with the user.

Do not:

- create the application folder
- start tailoring `cv/main.tex`
- start tailoring `cover-letter/main.tex`

until the interview has happened and the main decisions have been
summarised.

### What counts as the interview

The interview does not need to be long, but it must be explicit and
structured.

The minimum goal is to clarify:

- the intended role angle
- the main proof points
- the acceptable gaps
- special constraints
- the preferred build strategy

If the user already gives all of this clearly, the agent may treat that
as a completed interview only after summarising the decisions back in a
compact form.

### Required interview topics

Before the build starts, clarify these topics:

1. **Role angle**
   - What is the strongest angle for this role?
   - Which track is closest?
   - What should be first priority and second priority?

2. **Main evidence**
   - Which projects, roles, reports or materials should carry the application?
   - Which proof points are strongest for this role?

3. **Gaps and non-claims**
   - Which requirements are missing or only partially covered?
   - Which tools, domains or responsibilities must not be overstated?
   - Which gaps are acceptable to live with?

4. **Document constraints**
   - Language
   - image / no-image rule
   - preferred tone
   - any layout constraints
   - whether the CV should stay close to baseline or be more role-specific

5. **Workflow choice**
   - build locally first, or work section by section early
   - whether this should stay in local-edit mode or copy-paste mode after the first draft

### Preferred question style

Keep the interview focused and practical. Prefer short, high-value
questions such as:

- What should be the primary angle for this role?
- Which two or three proof points should carry the application?
- Which mismatch or missing requirement should we consciously accept?
- Are there any claims, tools or domains we should avoid overstating?
- Should the first draft stay close to the baseline, or should it be more tailored from the start?

Do not start writing the application while these questions are still
unresolved.

### Required output before build

Before building, the agent should summarise the outcome in a compact
pre-build brief that includes:

- role
- company
- language
- chosen track
- primary angle
- secondary angle
- main proof points
- accepted gaps
- constraints
- build mode

Only after this summary should the agent create the folder or write the
first draft.

### Where to store the decisions

Once the application folder exists, the pre-build decisions should be
reflected in:

- `notes/requirements.md`
- `notes/tailoring.md`
- `notes/editorial-decisions.md` when relevant
- `meta/` when a decision affects the whole application

### Rule for future runs

Whenever the user asks to start a new application:

1. read the job ad
2. run the pre-build interview
3. summarise the decisions
4. only then begin building (see `instructions/new-application.md`)

This is the default start-up workflow for this workspace.

---

## Case-workspace mode

### When to use this

Use a pre-build case workspace when:

- the user wants to park a case for later
- the user has provided company links, contact context, or role links
- there are multiple possible role angles
- the user explicitly says there is no time for the interview right now

### Core rule

A case workspace is **not** an application folder.

Do not:

- create `cv/main.tex`
- create `cover-letter/main.tex`
- copy templates
- start tailoring documents

until the interview has happened and the normal application workflow
begins.

### Folder location

Store pre-build case folders under:

- `data/source-material/context/cases/`

Use the naming format:

- `YYYY-MM-DD_Company_Case-Slug`

Example:

- `data/source-material/context/cases/2026-04-22_ExampleCo_unsolicited-CV`

### Recommended structure

Each pre-build case folder should contain:

- `README.md`
- `notes/`
- `sources/`
- `meta/`

Recommended files:

- `notes/current-understanding.md`
- `notes/interview-pending.md`
- `notes/positioning-options.md`
- `sources/context-index.md`
- `meta/case.md`
- `meta/case.json`

### What goes in the case folder

- saved links and context references
- contact notes
- company notes
- role notes
- known constraints
- unresolved questions for the interview
- candidate role angles

### What does not go in the case folder

- tailored CV drafts
- tailored cover-letter drafts
- exported PDFs
- final application metadata

### Transition to a real application

Once the interview is complete:

1. summarise the decisions (interview mode above)
2. create the real application folder under `data/applications/YYYY/`
   (see `instructions/new-application.md`)
3. use the case folder as source material
4. keep the case folder as context history

The case folder is therefore a staging area, not a replacement for the
application folder.
