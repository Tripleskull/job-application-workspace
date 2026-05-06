# Scripts

Small workspace helpers for scaffolding new applications.

## Scaffolding scripts

Two functionally equivalent scripts are provided — pick the one that matches
your shell. Both create the same `data/applications/YYYY/YYYY-MM-DD_Company_Role-Slug/`
folder with identical contents.

### `new-application.ps1` (Windows / PowerShell)

```powershell
.\scripts\new-application.ps1 `
  -Company "Acme Corp" `
  -Role "Junior Data Engineer" `
  -Language en `
  -Track data-engineering
```

### `new-application.sh` (macOS / Linux / WSL)

```bash
./scripts/new-application.sh \
  --company "Acme Corp" \
  --role "Junior Data Engineer" \
  --language en \
  --track data-engineering
```

If the bash script is not yet executable: `chmod +x scripts/new-application.sh`.

## Parameters

Both scripts accept the same parameters (different prefix syntax):

| PowerShell | bash | Required | Notes |
|---|---|---|---|
| `-Company` | `--company` | yes | Employer name, free text |
| `-Role` | `--role` | yes | Role title, free text |
| `-Language` | `--language` | no | `en` \| `da` (default: `en`) |
| `-Track` | `--track` | no | One of the catalog tracks (default: `general`) |
| `-Date` | `--date` | no | `YYYY-MM-DD` (default: today) |
| `-Status` | `--status` | no | Free text, written into metadata (default: `draft`) |
| `-JobAdPath` | `--job-ad-path` | no | Path to a file to copy into `job-ad/` |

Both scripts:

- Refuse to overwrite an existing folder.
- Validate the date format.
- ASCII-slugify Danish characters (`æ`/`ø`/`å` → `ae`/`oe`/`aa`) so folder
  names are filesystem-safe everywhere.

See `instructions/new-application.md` for the full workflow around the
script (when to run it, what the agent should do first, and how to fill
in the scaffolded files afterwards).
