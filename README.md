# cv

Personal CV and LinkedIn profile content, maintained in LaTeX for easy editing over time.

## Files

| File | Description |
|------|-------------|
| `cv.tex` | CV source in LaTeX |
| `linkedin.md` | LinkedIn About section and position descriptions |
| `Makefile` | Build script to generate `cv.pdf` |

## Build

```bash
make        # generates cv.pdf
make clean  # removes build artifacts
```

Requires `pdflatex` (install via `brew install --cask mactex`) or Docker running.
