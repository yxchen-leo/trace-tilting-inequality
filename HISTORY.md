# Version history

## Repository release v1.0.1 · 18 December 2026

Restore the trace formula in the README and proof outline. Separate the coefficient-one comparison and scalar gap checked in Lean from the matrix remainder in the paper. The manuscript and proof sources are unchanged from the 18 December layout update.

## Typesetting update · 18 December 2026

- The 8-page PDF leaves at least one inch of clear space on each side, including above the running title and below the page number. The abstract, notes, running heads and references use 10-point type.
- Balanced the title and kept the statement of Theorem 1.2 together.
- Added a [page margin check](scripts/check_pdf.py) and refreshed the [verification record](verification/README.md) and source archive digest.
- The manuscript date, mathematical text, numbering, Lean sources and licenses are unchanged.

## 1.0.0 · 16 December 2026

First repository edition of *A trace inequality for positive matrices and a commutator remainder*.

- Included the article, its TeX sources, bibliography and PDF.
- Reorganized the [standalone version](https://github.com/yxchen-leo/open-math-agents/tree/2d587124cbbe45ac7a3f588fcdef7306888d702f/research/mo-431996) for Lean 4.35.0 with pinned Mathlib dependencies.
- Separated 3 independently stated proof obligations from the proofs. The [theorem map](docs/theorem-map.md) locates 20 audited declarations.
- Added reproducible computations, source packaging, theorem comparison, kernel replay and a GitHub workflow.

A separate scalar module proves the strict gap between the reciprocals of the geometric and logarithmic means. The paper combines it with a spectral cutoff argument. The exact tests cover resolvents and a noncommuting rank-one family.

See the [earlier statement discussion](https://github.com/lefttosolve2/open-math-agents/issues/292241) and the [record of contributions](docs/contributions.md).
