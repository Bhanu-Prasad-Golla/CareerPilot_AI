<# First-time setup for CareerPilot AI (Windows). Needs Python 3.11+.
   Run from the project folder:  powershell -ExecutionPolicy Bypass -File .\setup.ps1 #>
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$ver = & python -c "import sys; print('%d.%d' % sys.version_info[:2])"
if ([version]$ver -lt [version]'3.11') { throw "Python 3.11+ required (found $ver)." }
python -m venv .venv
& .\.venv\Scripts\python.exe -m pip install --upgrade pip
& .\.venv\Scripts\python.exe -m pip install -r requirements.txt -r requirements-dev.txt
& .\.venv\Scripts\python.exe -m playwright install chromium
New-Item -ItemType Directory -Force private\master_cv, private\generated, private\job_inbox, data | Out-Null
Write-Host "`nOptional: install the Claude rules and your own profile:`n  powershell -ExecutionPolicy Bypass -File .\claude_rules\install-rules.ps1 -Personalize"
Write-Host "`nDone. Next: add your Master CV and facts - see 'Make it yours' in README.md."
