<#
  Install the CareerPilot AI Claude rules for THIS project on THIS PC.
    powershell -ExecutionPolicy Bypass -File .\claude_rules\install-rules.ps1 -Personalize
  -Personalize  ask questions and write your own profile files (answers stay on your PC)
  -Force        overwrite files that already exist in Claude's memory folder
  -DryRun       show what would happen, change nothing
  -AnswersFile  optional JSON file with answers (keys = placeholder names) instead of prompts
#>
param([switch]$Personalize, [switch]$Force, [switch]$DryRun, [string]$AnswersFile)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$key  = ($root -replace '[^A-Za-z0-9]', '-')            # Claude Code's project folder naming
$mem  = Join-Path $env:USERPROFILE ".claude\projects\$key\memory"
Write-Host "Claude memory folder: $mem"
if (-not $DryRun) { New-Item -ItemType Directory -Force $mem | Out-Null }

function Put($path, $text) {
    if ((Test-Path $path) -and -not $Force) { Write-Host "  skip (exists): $(Split-Path $path -Leaf)  [use -Force to overwrite]"; return }
    if ($DryRun) { Write-Host "  [dry-run] write $(Split-Path $path -Leaf)"; return }
    Set-Content -Path $path -Value $text -Encoding UTF8
    Write-Host "  wrote $(Split-Path $path -Leaf)"
}
$script:given = @{}
if ($AnswersFile) { (Get-Content $AnswersFile -Raw -Encoding UTF8 | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $script:given[$_.Name] = [string]$_.Value } }
function Ask($q, $default, $key) {
    if ($key -and $script:given.ContainsKey($key)) { return $script:given[$key] }
    if ($AnswersFile) { return $default }   # non-interactive: unanswered keys use their default
    $a = Read-Host "$q$(if ($default) { " [$default]" })"
    if ([string]::IsNullOrWhiteSpace($a)) { $default } else { $a.Trim() }
}
function YesNo($q, $default, $key) { if ((Ask "$q (y/n)" $default $key).ToLower().StartsWith('y')) { 'yes' } else { 'no (never include)' } }

# 1. generic rules
Write-Host "`nGeneric rules:"
foreach ($f in Get-ChildItem (Join-Path $PSScriptRoot 'memory') -Filter *.md | Where-Object { $_.Name -ne 'MEMORY.md' }) {
    Put (Join-Path $mem $f.Name) (Get-Content $f.FullName -Raw -Encoding UTF8)
}

# 2. your profile files
$v = @{}
if ($Personalize) {
    Write-Host "`nA few questions. Press Enter to accept the [default]. Nothing is stored in the repo."
    $v['TARGET_REGION'] = Ask 'Where do you want to work (countries/regions)' 'Germany and Europe' 'TARGET_REGION'
    $v['OUTREACH_REGION'] = Ask 'Only message people located in' $v['TARGET_REGION'] 'OUTREACH_REGION'
    $v['TARGET_ROLES'] = Ask 'Target roles (comma separated)' 'e.g. Embedded Software Engineer, Test Engineer' 'TARGET_ROLES'
    $v['JOB_TYPES'] = Ask 'Job types (full-time, internship, thesis, working student ...)' 'full-time' 'JOB_TYPES'
    $v['LOCATION'] = Ask 'Location to print on your CV (City, Country)' 'Your City, Your Country' 'LOCATION'
    $v['CV_LANGUAGE'] = Ask 'CV language' 'English' 'CV_LANGUAGE'
    $v['LETTER_LANGUAGE'] = Ask 'Cover letter language' $v['CV_LANGUAGE'] 'LETTER_LANGUAGE'
    $v['PHOTO'] = YesNo 'Put a photo on the CV?' 'n' 'PHOTO'
    $v['DOB'] = YesNo 'Put your date of birth on the CV?' 'n' 'DOB'
    $v['NATIONALITY'] = YesNo 'Put your nationality on the CV?' 'n' 'NATIONALITY'
    $v['VISA'] = YesNo 'Mention visa / work permit on the CV?' 'n' 'VISA'
    $v['EXCLUDE_TERMS'] = Ask 'Terms that must never be printed (comma separated, or none)' 'none' 'EXCLUDE_TERMS'
    $v['LANGUAGES'] = Ask 'Languages with the level you can PROVE (e.g. English C1 (certificate); German B1 (self-assessed))' '' 'LANGUAGES'
    $v['LINKEDIN_URL'] = Ask 'LinkedIn URL (optional)' 'not set' 'LINKEDIN_URL'
    $v['BACKGROUND'] = Ask 'One or two sentences about your background (degree, current/last job)' '(fill in)' 'BACKGROUND'
    $v['VERIFIED_FACTS'] = Ask 'Verified facts/certificates, separated by ;' '(fill in)' 'VERIFIED_FACTS'
} else {
    Write-Host "`nProfile files are copied with {{PLACEHOLDERS}}: edit them, or re-run with -Personalize -Force."
}
Write-Host "`nYour profile files:"
foreach ($t in Get-ChildItem (Join-Path $PSScriptRoot 'templates') -Filter *.template.md) {
    $text = Get-Content $t.FullName -Raw -Encoding UTF8
    foreach ($k in $v.Keys) { $text = $text.Replace("{{$k}}", $v[$k]) }
    Put (Join-Path $mem ($t.Name -replace '\.template', '')) $text
}

# 3. index
$idx = Join-Path $mem 'MEMORY.md'
$lines = Get-Content (Join-Path $PSScriptRoot 'memory\MEMORY.md') -Encoding UTF8
$have = if (Test-Path $idx) { Get-Content $idx -Encoding UTF8 } else { @() }
$new = $lines | Where-Object { $have -notcontains $_ }
if ($new -and -not $DryRun) { Add-Content -Path $idx -Value $new -Encoding UTF8; Write-Host "`nUpdated MEMORY.md index." }
Write-Host "`nDone. Also edit config\cv.toml (location, exclude_terms) and config\search.toml to match your answers."
