---
name: application-workflow
description: "Standing steps for every application: live-check the posting, show the job description first, tailor truthfully, then outreach drafts"
metadata:
  type: feedback
---

For EVERY application:
1. **Check the posting is still live on the employer's own system** (`python -m careerpilot live <id>`). A job-board listing alone is not proof. If the status is closed or unknown, ask the user to open the employer page first. Then **show the full job description first** (tasks, requirements, language, start/duration, contact) and only then tailor the CV and cover letter.
2. Map every job requirement to an approved fact. Use the posting's own wording only where a fact supports it. For any keyword without a fact, ask the user to confirm it (never invent) and report the honest coverage percentage.
3. Keep the CV ATS-friendly, reverse-chronological, concise and readable (1 page preferred, 2 at most). See [[cv-chronological-order]].
4. Projects: show only the ones closest to the job's domain.
5. Run the mandatory [[three-step-review-rule]] before approval.
6. After a submitted application, prepare referral/recruiter outreach drafts (connection note maximum 200 characters, plus a follow-up). The user sends them manually. Never automate LinkedIn through a browser extension; company application portals are fine if the user logs in and you stop before Submit. See [[linkedin-approval-workflow]].
7. Same standard for every application.

**Why:** recruiters skim hundreds of CVs; generic or inaccurate documents get rejected, and postings that are already closed waste the user's time.
**How to apply:** follow in order. Personal targets and CV preferences live in [[careerpilot-targets]] and [[careerpilot-cv-decisions]]. Truthfulness: [[careerpilot-constraints]].
