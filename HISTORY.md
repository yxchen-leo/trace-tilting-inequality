# Version history

## Repository and manuscript v1.2.0 · 22 December 2026

- Give a two-sided resolvent bound in the proof of the cutoff derivative. Explain how to integrate the bounds before differentiating.
- Link each numbered result and formula to its independent statement and its proof. Increase the comparison from 12 to 28 targets, with another 78 supporting declarations.
- Prove both matrix integrals, the derivative and the integrated column bound. Recover the mixture estimates in the original variable. Verify the sum-of-squares identity and the strict commutator bound.
- Verify the two finite grids with Lean. Keep the independent Python checks, including the commutator norm calculation.

## Repository and manuscript v1.1.0 · 20 December 2026

- Give the antecedent of (4.5), spell out the cutoff derivative and cancellation, and justify strictness on the support of the congruence matrix.
- Integrate the separate proofs of the sharp comparison, equality for singular inputs, stability and optimality. Include the weighted integral in the notation of the manuscript.
- Verify the rank-one example for real parameters and state the scope of the exact finite tests.
- Distinguish the diagonal catalogue statement from MathOverflow 431996 and prove both in Lean. Compare 12 statements and check 33 additional declarations.
- Include nested Lean modules in the ancillary archive and update the standalone checker to use the Lean module system.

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
- Separated 3 independently stated proof obligations from the proofs. The [original theorem map](https://github.com/yxchen-leo/trace-tilting-inequality/blob/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88/docs/theorem-map.md) locates 20 audited declarations.
- Added reproducible computations, source packaging, theorem comparison, kernel replay and a GitHub workflow.

A separate scalar module proves the strict gap between the reciprocals of the geometric and logarithmic means. The paper combines it with a spectral cutoff argument. The exact tests cover resolvents and a noncommuting rank-one family.

See the [earlier statement discussion](https://github.com/lefttosolve2/open-math-agents/issues/292241) and the [record of contributions](docs/contributions.md).
