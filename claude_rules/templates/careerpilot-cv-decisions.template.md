---
name: careerpilot-cv-decisions
description: "The user's decisions on CV and cover-letter content and format"
metadata:
  type: feedback
---

- Photo on CV: {{PHOTO}}
- Date of birth on CV: {{DOB}}
- Nationality on CV: {{NATIONALITY}}
- Visa / work permit on CV: {{VISA}}
- Location printed on CV: {{LOCATION}} (always this value; never the job's city)
- Language: CV in {{CV_LANGUAGE}}, cover letters in {{LETTER_LANGUAGE}}
- Terms never to print (internal tool or project names): {{EXCLUDE_TERMS}}
- Output: A4 PDF, German-style layout. Settings live in `config/cv.toml`, not as facts.
- Job titles are copied exactly as on the employer's certificate or contract.

**How to apply:** respect these in every CV or cover-letter change; see [[careerpilot-constraints]] and [[cv-chronological-order]].
