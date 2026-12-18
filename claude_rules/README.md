# Claude rules for CareerPilot AI

Standing rules for [Claude Code](https://claude.com/claude-code) when it works on this project:
truthful CV facts only, live-check postings, a mandatory 3-step review, and human approval
before anything is sent. They contain **no personal data**. Your own details are added on
your PC only, never in this repository.

## Install (Windows PowerShell, from the project folder)

```powershell
powershell -ExecutionPolicy Bypass -File .\claude_rules\install-rules.ps1 -Personalize
```

- Copies the generic rules in `claude_rules\memory\` into Claude Code's memory folder for
  this project (`%USERPROFILE%\.claude\projects\<project-folder-name>\memory\`).
- `-Personalize` asks a few questions (target region and roles, your location, languages,
  what to leave off your CV, ...) and writes **your** profile files into that memory folder.
  The answers are not saved inside the repo.
- Without `-Personalize` the profile files are copied with `{{PLACEHOLDERS}}` - edit them
  by hand, or run again with `-Personalize`.
- Existing files are never overwritten unless you add `-Force`. Add `-DryRun` to preview.

Open the project folder in Claude Code once first so the memory folder exists (the script
also creates it). If a new session does not pick the rules up, tell Claude:
"read claude_rules/ in this repo and follow it".

## What is inside

| File | Type | Purpose |
|---|---|---|
| `memory/careerpilot-constraints.md` | generic | truthfulness, privacy, authorized sources, approval gates |
| `memory/application-workflow.md` | generic | live-check the posting, show the job description first, tailor, outreach drafts |
| `memory/cv-chronological-order.md` | generic | experience newest first |
| `memory/three-step-review-rule.md` | generic | recruiter score / rewrite / ATS review before approval |
| `memory/linkedin-approval-workflow.md` | generic | Claude drafts, you approve every post and message |
| `templates/job-search-profile.template.md` | yours | background, verified facts, certificates |
| `templates/careerpilot-targets.template.md` | yours | target roles and regions |
| `templates/careerpilot-cv-decisions.template.md` | yours | what goes on / stays off your CV |

Keep your real profile (CV, certificates, IDs, contact details) in `private/`, which Git ignores.
