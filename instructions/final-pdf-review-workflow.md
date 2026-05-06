# Final PDF Review Workflow

Use this workflow after the CV and cover letter compile to PDF and before
submission.

The purpose is to review the actual rendered documents against the actual
application context and flag anything important before the application is
considered ready.

## Core rule

The final review must check both:

- the compiled PDFs
- the application context behind them

Do not treat a LaTeX source review as enough. The final check must be
based on the rendered result.

## Required inputs

Before running this review, gather:

- the job ad text, URL, or saved copy in `job-ad/`
- the compiled CV PDF (`exports/cv-Firstname-Lastname.pdf` or `cv/main.pdf`)
- the compiled cover-letter PDF (`exports/cover-letter-Firstname-Lastname.pdf` or `cover-letter/main.pdf`)
- the current application notes in `notes/`
- any explicit user decisions already made for this application

If a PDF is missing or stale relative to the current `.tex`, recompile it
locally (see `AGENTS.md` → Compilation policy) before reviewing — do not
run the review against an outdated render. Most modern AI assistants can
read the PDFs directly; no manual upload or verbal description is needed.

Typical context files to read first:

- `notes/requirements.md`
- `notes/tailoring.md`
- `notes/editorial-decisions.md`
- `meta/`

## Non-negotiable rules

- Review the job ad first, not last.
- Review the PDFs, not only the `.tex` files.
- Check fit, credibility, and formatting separately.
- Flag important considerations even if they are not hard errors.
- Never approve an unsupported tool claim just because it improves keyword match.
- Never recommend adding private-repository material.
- If the user has explicitly chosen a tradeoff, keep that tradeoff in mind
  and judge the PDFs against it.
- Findings come first in the response.

## Step 1: Read the context

Extract the most important context before judging the PDFs.

Minimum context to capture:

- role title
- employer / organisation
- language
- main tasks
- required tools or named systems
- evidence priorities
- explicit user decisions

Examples of explicit user decisions:

- analysis first, communication second
- no direct claim of [Tool X]
- keep the chosen CV layout loyal
- simple cover-letter style
- include [specific evidence]

## Step 2: Check the CV PDF

Review the actual PDF, not the intended structure.

Check:

- role fit is visible within a fast skim
- headline and profile align with the job ad
- target section is specific enough to the employer and role
- experience bullets support the chosen angle
- education supports the role credibly
- technical skills support the ad without overclaiming
- professional skills support the ad without sounding generic
- optional sections help more than they distract
- links, labels, and section headers render cleanly

Also check for visual and layout issues:

- awkward line breaks
- too much empty space
- overloaded sections
- inconsistent heading size
- broken icons or missing resources
- odd page breaks
- broken links or unreadable link text
- encoding issues or malformed non-ASCII characters

## Step 3: Check the cover-letter PDF

Check:

- the opening clearly matches the role and organisation
- motivation sounds specific, not generic
- the analytical / technical proof matches the job ad
- communication and stakeholder proof are visible
- any bullets actually strengthen the case
- tone sounds like the candidate, not a template
- the letter does not quietly introduce unsupported claims
- the closing is natural and proportionate

Also check rendered quality:

- clean spacing
- readable line lengths
- no awkward address or title formatting
- no broken non-ASCII characters
- no formatting that makes the document look unfinished

## Step 4: Check against the job ad

Run a deliberate mismatch check against the posting.

For each important requirement, decide whether it is:

- clearly covered
- partially covered
- missing
- intentionally not claimed

Pay special attention to:

- named tools and platforms
- responsibility areas (e.g. reporting, on-call, mentoring)
- decision support and management-facing output
- written communication
- stakeholder collaboration
- work in a larger organisation
- domain knowledge and certifications
- quantitative profile and education

## Step 5: Flag important considerations

Not every issue is a defect. Some are important considerations that
should still be surfaced.

Examples:

- a central tool is missing and should be consciously accepted as a gap
- the CV is strong but slightly short
- the cover letter is credible but could signal more domain relevance
- the layout is clean but a sidebar heading wraps awkwardly
- the documents are good enough to send even though one requirement is
  only indirectly covered

Important considerations should be flagged even when the documents are
still submission-ready.

## Step 6: Produce the review in a fixed format

The default final-review output should use this structure:

1. `Findings`
2. `Important considerations`
3. `What is working`
4. `Submission status`

### Findings

List the most important issues first.

Each finding should say:

- what the issue is
- whether it is content, credibility, or formatting
- where it appears
- why it matters for this specific job ad

Severity labels:

- `Blocking`: should be fixed before sending
- `Important`: should usually be fixed or consciously accepted
- `Minor`: polish only

### Important considerations

Use this section for non-blocking tradeoffs or risks that the user should
be aware of.

### What is working

Keep this concise and specific. Mention only the strongest aligned aspects.

### Submission status

Use one of these:

- `Ready to send`
- `Ready to send with accepted gaps`
- `Revise before sending`

## Hard review standards

The review should fail the application if any of the following are true:

- the employer or role is wrong
- the language is wrong for the application
- there is an unsupported factual claim
- the PDF has a visible rendering problem that weakens professionalism
- a major requirement from the job ad is accidentally contradicted

The review should flag but not necessarily fail the application if:

- one named tool is missing but adjacent evidence is strong
- the document is slightly short
- one section is more generic than the rest
- one layout detail is awkward but still readable

## Practical review heuristics

- If the job ad names a tool explicitly, check whether it is addressed
  directly or deliberately left out.
- If the job ad emphasises communication, make sure it appears in both
  the CV and cover letter.
- If the job ad emphasises decision support, make sure the documents
  mention outputs used by others, not just analysis for its own sake.
- If the role is in a public or politically sensitive organisation, check
  whether the documents sound appropriate for that context.
- If the CV looks visually light, do not assume that is only a design
  issue. It may weaken perceived depth.

## Rule for future runs

Whenever the user asks for a final check, last review, PDF review, or
submission review:

- check the PDFs
- check the job-ad context
- flag important considerations explicitly
- return findings first

This is the default final-review protocol for this workspace.
