# Brandon Howe resume - Typst project

Modeled on Trey Hunner's `resume.cls` layout using EB Garamond (vendored in `fonts/`).

## Build

From the website repository root, run:

```bash
typst compile --font-path resume/fonts resume/main.typ public/brandon-howe-resume.pdf
typst compile --font-path resume/fonts resume/policy.typ resume/brandon-howe-resume-policy.pdf
```

For automatic rebuilding while you edit:

```bash
typst watch --font-path resume/fonts resume/main.typ public/brandon-howe-resume.pdf
```

## Fonts

`fonts/` holds EB Garamond (Regular, Italic, Bold, Bold Italic, SIL OFL 1.1) so the PDF builds identically across machines without needing system fonts installed.
