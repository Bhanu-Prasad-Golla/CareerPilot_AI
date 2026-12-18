---
name: three-step-review-rule
description: "Every new application passes a 3-step recruiter review (score / rewrite / ATS scan) before approval"
metadata:
  type: feedback
---

For every new CV and cover letter: save the initial spec as `review_spec_initial.json`, then add a `three_step_review` block and set `cv.role` to the exact vacancy title, then run `render-reviewed`:
1. **Senior-recruiter score** with 5 keywords and 3 red flags (label the score an internal heuristic, not an employer ATS score).
2. **Rewrites** of weak bullets in an "accomplished X, measured by Y, by doing Z" shape.
3. **Sections skipped or shortened** and why, including an ATS and similar-resume scan.

The code (`careerpilot/cv/recruiter_review.py`) blocks approval until the block is present. Full text: `config/cv_tailoring_instructions.md`.

**Why:** an independent second pass catches generic wording, missing keywords and layout problems before a human recruiter sees them.
**How to apply:** never invent metrics for the "Y"; keywords the user does not have are never claimed. See [[application-workflow]].
