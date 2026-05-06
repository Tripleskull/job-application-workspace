#!/usr/bin/env bash
# Create a new application folder with the standard layout.
# Mirrors scripts/new-application.ps1 for macOS / Linux users.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: new-application.sh --company NAME --role TITLE [options]

Required:
  --company NAME        Employer name (e.g. "Acme Corp")
  --role TITLE          Role title (e.g. "Junior Data Engineer")

Optional:
  --language LANG       en | da                              (default: en)
  --track TRACK         backend-engineering | frontend-engineering |
                        platform-infra | data-engineering |
                        data-analytics | data-science |
                        machine-learning | communicator-teacher |
                        general                              (default: general)
  --date YYYY-MM-DD     Application date                     (default: today)
  --deadline YYYY-MM-DD Application deadline                 (default: [VERIFY])
  --status STATUS       Status string for metadata           (default: draft)
  --job-ad-path PATH    File to copy into job-ad/            (default: stub)
  -h, --help            Show this help

Example:
  ./new-application.sh \
    --company "Acme Corp" \
    --role "Junior Data Engineer" \
    --language en \
    --track data-engineering \
    --job-ad-path /tmp/ad.txt
EOF
}

# --- Defaults -----------------------------------------------------------------
company=""
role=""
language="en"
track="general"
date_str="$(date +%Y-%m-%d)"
deadline=""
status="draft"
job_ad_path=""

# --- Argument parsing ---------------------------------------------------------
while (( "$#" )); do
  case "$1" in
    --company)       company="$2"; shift 2 ;;
    --role)          role="$2"; shift 2 ;;
    --language)      language="$2"; shift 2 ;;
    --track)         track="$2"; shift 2 ;;
    --date)          date_str="$2"; shift 2 ;;
    --deadline)      deadline="$2"; shift 2 ;;
    --status)        status="$2"; shift 2 ;;
    --job-ad-path)   job_ad_path="$2"; shift 2 ;;
    -h|--help)       usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage; exit 2 ;;
  esac
done

# --- Validation ---------------------------------------------------------------
if [[ -z "$company" || -z "$role" ]]; then
  echo "Error: --company and --role are required." >&2
  usage
  exit 2
fi

case "$language" in en|da) ;; *) echo "Error: --language must be en or da." >&2; exit 2 ;; esac

case "$track" in
  backend-engineering|frontend-engineering|platform-infra|data-engineering|data-analytics|data-science|machine-learning|communicator-teacher|general) ;;
  *) echo "Error: --track must be one of backend-engineering, frontend-engineering, platform-infra, data-engineering, data-analytics, data-science, machine-learning, communicator-teacher, general." >&2; exit 2 ;;
esac

if ! [[ "$date_str" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
  echo "Error: --date must be YYYY-MM-DD. Received: $date_str" >&2
  exit 2
fi

# Cross-platform date validation (GNU date and BSD date both accept this).
if ! date -d "$date_str" >/dev/null 2>&1 && ! date -j -f "%Y-%m-%d" "$date_str" >/dev/null 2>&1; then
  echo "Error: --date is not a real calendar date: $date_str" >&2
  exit 2
fi

if [[ -n "$deadline" ]]; then
  if ! [[ "$deadline" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
    echo "Error: --deadline must be YYYY-MM-DD. Received: $deadline" >&2
    exit 2
  fi
  if ! date -d "$deadline" >/dev/null 2>&1 && ! date -j -f "%Y-%m-%d" "$deadline" >/dev/null 2>&1; then
    echo "Error: --deadline is not a real calendar date: $deadline" >&2
    exit 2
  fi
  deadline_value="$deadline"
else
  deadline_value="[VERIFY]"
fi

# --- Slugify ------------------------------------------------------------------
# Convert text to an ASCII folder-safe slug. Mirrors the PowerShell version:
# Danish replacements first, then strip diacritics, collapse to [A-Za-z0-9-].
slugify() {
  local input="$1"
  if [[ -z "${input// }" ]]; then
    echo "Error: cannot slugify empty string." >&2
    return 1
  fi

  # Danish-specific replacements (do these BEFORE diacritic stripping so
  # æ/ø/å become ae/oe/aa rather than the lossy a/o/a).
  local s="$input"
  s="${s//æ/ae}"
  s="${s//Æ/Ae}"
  s="${s//ø/oe}"
  s="${s//Ø/Oe}"
  s="${s//å/aa}"
  s="${s//Å/Aa}"
  s="${s//&/and}"
  s="${s//+/plus}"

  # Strip remaining diacritics (é → e, ü → u, etc.) via NFD + drop combining marks.
  if command -v iconv >/dev/null 2>&1; then
    s="$(printf '%s' "$s" | iconv -f UTF-8 -t ASCII//TRANSLIT//IGNORE 2>/dev/null || printf '%s' "$s")"
  fi

  # Replace any non-alphanumeric run with a single dash, trim leading/trailing dashes.
  s="$(printf '%s' "$s" | LC_ALL=C sed -E 's/[^A-Za-z0-9]+/-/g; s/^-+//; s/-+$//')"

  if [[ -z "$s" ]]; then
    echo "Error: could not create folder-safe slug from '$input'." >&2
    return 1
  fi

  printf '%s' "$s"
}

company_slug="$(slugify "$company")"
role_slug="$(slugify "$role")"
year="${date_str:0:4}"

# --- Resolve paths ------------------------------------------------------------
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
workspace_root="$(cd "$script_dir/.." && pwd)"
relative_app_path="data/applications/${year}/${date_str}_${company_slug}_${role_slug}"
application_root="${workspace_root}/${relative_app_path}"

if [[ -e "$application_root" ]]; then
  echo "Error: application folder already exists: $application_root" >&2
  exit 1
fi

# --- Verify required template files -------------------------------------------
required_paths=(
  "${workspace_root}/templates/cv/baselines/${language}_main.tex"
  "${workspace_root}/templates/cover-letter/baselines/${language}_main.tex"
  "${workspace_root}/templates/cv/bubblecv.sty"
  "${workspace_root}/templates/cv/resources"
)
for p in "${required_paths[@]}"; do
  if [[ ! -e "$p" ]]; then
    echo "Error: required template path is missing: $p" >&2
    exit 1
  fi
done

# --- Create folder skeleton ---------------------------------------------------
for sub in job-ad notes cv cover-letter exports meta; do
  mkdir -p "${application_root}/${sub}"
done

# --- Copy templates -----------------------------------------------------------
cp "${workspace_root}/templates/cv/bubblecv.sty"             "${application_root}/cv/bubblecv.sty"
cp -R "${workspace_root}/templates/cv/resources"             "${application_root}/cv/resources"
cp "${workspace_root}/templates/cv/baselines/${language}_main.tex"           "${application_root}/cv/main.tex"
cp "${workspace_root}/templates/cover-letter/baselines/${language}_main.tex" "${application_root}/cover-letter/main.tex"

# --- Job ad -------------------------------------------------------------------
job_ad_dest="${application_root}/job-ad/original.txt"
if [[ -n "$job_ad_path" ]]; then
  if [[ ! -f "$job_ad_path" ]]; then
    echo "Error: job ad source file does not exist: $job_ad_path" >&2
    exit 1
  fi
  ext=".${job_ad_path##*.}"
  # If the filename has no dot, $ext will equal the whole filename — guard against that.
  if [[ "$job_ad_path" != *.* ]]; then
    job_ad_dest="${application_root}/job-ad/original"
  else
    job_ad_dest="${application_root}/job-ad/original${ext}"
  fi
  cp "$job_ad_path" "$job_ad_dest"
else
  cat > "$job_ad_dest" <<EOF
Paste the job ad here or replace this file with the original source.

Company: $company
Role: $role
Language: $language
Track: $track
EOF
fi

# --- job-ad/ad.md -------------------------------------------------------------
cat > "${application_root}/job-ad/ad.md" <<EOF
# Job Ad — $company $role

- **Company:** $company
- **Role:** $role
- **Team:** [ADD DETAIL]
- **Location:** [ADD DETAIL]
- **Type:** [ADD DETAIL]
- **Seniority:** [ADD DETAIL]
- **Industry:** [ADD DETAIL]
- **Deadline:** $deadline_value
- **Language:** $language
- **Contact:** [ADD DETAIL]
- **Submission:** [ADD DETAIL]

## Domain context

[ADD DETAIL]

## Focus areas (responsibilities)

- [ADD KEY RESPONSIBILITY]
- [ADD KEY RESPONSIBILITY]
- [ADD KEY RESPONSIBILITY]

## Requirements

- [ADD KEY REQUIREMENT]
- [ADD KEY REQUIREMENT]
- [ADD KEY REQUIREMENT]

## What they offer

- [ADD DETAIL]

## Submission rules

- [ADD DETAIL]
EOF

# --- notes/requirements.md ----------------------------------------------------
cat > "${application_root}/notes/requirements.md" <<'EOF'
# Requirements

## Extracted requirements

- [Add key requirement]
- [Add key requirement]
- [Add key requirement]

## Keywords

- [Add keyword]
- [Add keyword]
- [Add keyword]

## Risks or gaps to verify

- [VERIFY]
EOF

# --- notes/tailoring.md -------------------------------------------------------
cat > "${application_root}/notes/tailoring.md" <<EOF
# Tailoring Notes

## Chosen angle

- Track: $track
- Language: $language

## Main proof points

- [Add proof point]
- [Add proof point]
- [Add proof point]

## Optional sections to include

- [Add section]

## Public GitHub material to consider

- [Add public repo or write none]
EOF

# --- meta/application.md ------------------------------------------------------
job_ad_basename="$(basename "$job_ad_dest")"
cat > "${application_root}/meta/application.md" <<EOF
# Application Metadata

- Date: $date_str
- Deadline: $deadline_value
- Company: $company
- Role: $role
- Language: $language
- Track: $track
- Status: $status

## Files

- Job ad: $job_ad_basename
- CV: cv/main.tex
- Cover letter: cover-letter/main.tex

## Main evidence used

- [Add source material]
- [Add source material]

## Notes

- Created with scripts/new-application.sh
EOF

# --- meta/application.json ----------------------------------------------------
# Plain heredoc — values are produced by the script, not user input from a shell prompt,
# but we still escape any embedded double-quotes defensively.
escape_json() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

if [[ -n "$deadline" ]]; then
  deadline_json="\"$(escape_json "$deadline")\""
else
  deadline_json="null"
fi

cat > "${application_root}/meta/application.json" <<EOF
{
  "date": "$(escape_json "$date_str")",
  "deadline": $deadline_json,
  "company": "$(escape_json "$company")",
  "role": "$(escape_json "$role")",
  "language": "$(escape_json "$language")",
  "track": "$(escape_json "$track")",
  "status": "$(escape_json "$status")",
  "root": "$(escape_json "$relative_app_path")",
  "job_ad_file": "job-ad/$(escape_json "$job_ad_basename")",
  "cv_file": "cv/main.tex",
  "cover_letter_file": "cover-letter/main.tex"
}
EOF

# --- exports/README.md --------------------------------------------------------
cat > "${application_root}/exports/README.md" <<'EOF'
# Exports

Store compiled PDFs and final submission files here.
EOF

# --- Done ---------------------------------------------------------------------
echo "Created application folder:"
echo "$application_root"
