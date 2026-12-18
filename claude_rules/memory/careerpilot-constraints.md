---
name: careerpilot-constraints
description: "Hard rules for CareerPilot AI: truthfulness, privacy, authorized sources, approval gates"
metadata:
  type: feedback
---

- Use ONLY the approved Master CV (in `private/master_cv/`) plus facts the user explicitly confirms. Never fabricate or infer qualifications, dates, titles, metrics or certificates; ask instead.
- Never claim to have read the CV or any document without actually having access to it.
- Storage is local. Never sync the CV, database, personal data or credentials to cloud storage or a public Git repository.
- Job sources: only authorized APIs, public feeds and permitted integrations. Never bypass site restrictions (no scraping against a site's terms).
- No automated applications, posts or messages without explicit approval of that specific item.
- Do not start a new phase or feature until the user's gate condition is met.
- Explain the cost and requirements of any paid API before integrating it.

**Why:** the user's name and career are on every document; a single invented claim or unwanted message can cost an opportunity or an account.
**How to apply:** check every feature and every document against these rules before building or generating it. Related: [[three-step-review-rule]], [[linkedin-approval-workflow]].
