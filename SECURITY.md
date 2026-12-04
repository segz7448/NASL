# Security policy

## What counts as a security issue here

NASL is a license-text project. It ships no executable software. The
issues that matter most are wording defects in the license that could be
exploited: an ambiguous patent trigger, a condition that can be read two
opposite ways, or a gap that lets someone claim permissions the license
does not grant.

The validation workflow in `.github/workflows/` also guards the project:
if the workflow itself can be abused (for example through a pull
request that changes what gets validated), treat that as a security
report too.

## How to report

Open an issue in the repository describing the defect and the section
affected. If the defect is sensitive (for example an actively exploited
reading of the text), contact the project owner directly through the
channel the owner publishes in the repository profile.

Do not open pull requests that change legally operative text to "fix" a
security issue without owner approval: license-text changes require
explicit project owner approval (`docs/project-governance.md`).

## Response

The project owner gives security reports priority review. There is no
formal response-time commitment while the project is a draft.
