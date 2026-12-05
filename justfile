set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

# Build the current working tree and upload changed files over FTPS.
# Flags: --dry --verify --full --prune --verbose
[windows]
deploy *args:
    $changes = git status --porcelain; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }; if ($changes) { Write-Warning 'deploying uncommitted changes from the working tree' }
    node scripts/ftps-upload.mjs --build {{args}}

# Build the current working tree and upload changed files over FTPS.
# Flags: --dry --verify --full --prune --verbose
[unix]
deploy *args:
    changes="$(git status --porcelain)" || exit; if [ -n "$changes" ]; then echo 'warning: deploying uncommitted changes from the working tree' >&2; fi
    node scripts/ftps-upload.mjs --build {{args}}

# Upload the locally configured document-root files.
ftps-root *args:
    node scripts/ftps-upload.mjs --root {{args}}

# Store the FTPS password locally (Windows DPAPI or shared Linux/macOS credentials).
ftps-login:
    node scripts/ftps-upload.mjs --login
