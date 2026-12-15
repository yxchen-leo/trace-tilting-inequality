# Version history

## 1.0.0 · 16 December 2026

First repository edition of *A trace inequality for positive matrices and a commutator remainder*.

- Included the article, its TeX sources, bibliography and PDF.
- Reorganized the [standalone version](https://github.com/yxchen-leo/open-math-agents/tree/2d587124cbbe45ac7a3f588fcdef7306888d702f/research/mo-431996) for Lean 4.35.0 with pinned Mathlib dependencies.
- Separated 3 independently stated proof obligations from the proofs. The [theorem map](docs/theorem-map.md) locates 20 audited declarations.
- Added reproducible computations, source packaging, theorem comparison, kernel replay and a GitHub workflow.

A separate scalar module proves the strict gap between the reciprocals of the geometric and logarithmic means. The paper combines it with a spectral cutoff argument. The exact tests cover resolvents and a noncommuting rank-one family.

See the [earlier statement discussion](https://github.com/lefttosolve2/open-math-agents/issues/292241) and the [record of contributions](docs/contributions.md).
