# Alternative CV Templates

The default CV in this workspace uses **Bubble CV** (sidebar layout, designed
look). The alternatives in this folder are drop-in replacements for
`cv/main.tex` if you prefer a different style.

## What's here

- `moderncv/` — classic academic / banking style (single-column or two-column).
  Uses the `moderncv` package shipped with most TeX distributions. No
  vendoring needed.
- `minimal/` — plain `article` class, no fancy package. Single-column,
  timeless, maximum compatibility, lowest visual signal. The "engineer
  who wants their CV to look like a man page" choice.

Both ship with EN and DA baselines.

## How to switch a single application to an alternative

1. Scaffold a new application as usual:
   ```powershell
   .\scripts\new-application.ps1 -Company "..." -Role "..." -Language en -Track general
   ```
2. Replace the contents of `cv/main.tex` with the contents of the
   alternative baseline you want, e.g.
   `templates/alternatives/moderncv/en_main.tex`.
3. For `moderncv`, you can delete `cv/bubblecv.sty` and `cv/resources/`
   (no longer needed).
4. For `minimal`, the same: delete `bubblecv.sty` and `resources/`.
5. Compile as usual:
   ```bash
   cd cv && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
   ```

## How to make an alternative your default

If you want every new application to use, say, `moderncv` instead of
Bubble CV, replace the canonical baselines:

```bash
cp templates/alternatives/moderncv/en_main.tex templates/cv/baselines/en_main.tex
cp templates/alternatives/moderncv/da_main.tex templates/cv/baselines/da_main.tex
```

For `moderncv` and `minimal` you should also adjust the script so it
stops copying `bubblecv.sty` and `resources/` (which the alternative
templates don't use). Edit the relevant `Copy-Item` (PowerShell) or `cp`
(bash) lines in `scripts/new-application.ps1` / `scripts/new-application.sh`.

## When to choose what

| Style | Best for | Preview |
|---|---|---|
| **Bubble CV** (default) | Designed look, sidebar with skills/languages, applications in design-aware industries, candidates who want visual distinction | [PDF](../../docs/previews/cv-bubblecv.pdf) |
| **moderncv** | Academic, traditional industries (finance, law-adjacent, gov), conservative recruiters, longer CVs with many sections | [PDF](../../docs/previews/cv-moderncv.pdf) |
| **minimal** | Senior engineers, applications in technical-reading-heavy environments (FAANG, infra-heavy roles), candidates who want zero design overhead | [PDF](../../docs/previews/cv-minimal.pdf) |

Cover letters have their own three styles in
`templates/cover-letter/` — the default is style-agnostic and pairs
with any CV layout.
