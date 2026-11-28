# Brandon Howe resume - Typst project

## Build

From the website repository root, run:

```powershell
typst compile resume/main.typ public/brandon-howe-resume.pdf
```

For automatic rebuilding while you edit:

```powershell
typst watch resume/main.typ public/brandon-howe-resume.pdf
```

## Icons

`icons/` holds the six header contact marks as SVGs, vendored from
[Font Awesome Free 6](https://fontawesome.com/license/free) (icons are CC BY 4.0).
They are recolored white for the navy header, so they are only usable on a dark
background. Typst resolves the relative `icons/...` paths from `main.typ`.
