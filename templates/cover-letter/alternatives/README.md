# Alternative Cover-Letter Templates

The default cover letter (`templates/cover-letter/baselines/`) is a simple
article-class letter — clean, minimal, pairs visually with any CV style.
The alternatives in this folder are drop-in replacements when you want a
different look.

## What's here

- `moderncv-letter/` — uses the `moderncv` package's built-in letter
  environment. Sender, recipient, opening, and closing are formatted by
  the package; you write only the body. Pairs naturally with the
  `moderncv` CV alternative.
- `formal-block/` — traditional business-letter format using LaTeX's
  `letter` document class. Sender block top-right, recipient + date
  top-left, justified body, formal "Re:" subject line, formal closing.
  Suited for conservative industries (finance, law-adjacent, public
  sector).

Only English baselines are shipped. To add Danish, copy the `en_main.tex`
to `da_main.tex` and translate the static strings — the LaTeX structure
is identical.

## How to use one

When scaffolding a new application, the script copies the **default**
cover-letter baseline (`templates/cover-letter/baselines/<lang>_main.tex`).
To use an alternative for a single application:

1. Scaffold as usual:
   ```powershell
   .\scripts\new-application.ps1 -Company "..." -Role "..." -Language en -Track general
   ```
2. Replace the contents of `cover-letter/main.tex` with the contents of
   the alternative you want, e.g.
   `templates/cover-letter/alternatives/moderncv-letter/en_main.tex`.
3. Compile as usual:
   ```bash
   cd cover-letter && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
   ```

To make an alternative your default, copy it over the canonical baseline:

```bash
cp templates/cover-letter/alternatives/moderncv-letter/en_main.tex \
   templates/cover-letter/baselines/en_main.tex
```

## When to choose what

| Style | Best for | Preview |
|---|---|---|
| **Default** (article-class) | Tech, startups, design-aware industries — pairs with any CV layout | [PDF](../../../docs/previews/cover-letter-default.pdf) |
| **moderncv-letter** | Anyone using the moderncv CV — keeps the sender/recipient blocks visually consistent | [PDF](../../../docs/previews/cover-letter-moderncv.pdf) |
| **formal-block** | Banking, law, government, regulated industries — signals restraint and convention | [PDF](../../../docs/previews/cover-letter-formal-block.pdf) |
