# A trace inequality for positive matrices and a commutator remainder

**Chen Yanxi** · Manuscript dated 16 December 2026 · Typeset 18 December 2026 · 8 pages

[Read the paper](output/pdf/TraceTilting.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/trace-tilting-inequality/releases)

Let $A,B,C$ be positive semidefinite complex matrices with $A+B=I$. Put $X=CAC$ and $Y=CBC$. For $0<s<1$,

$$
\mathrm{tr}(X^{1+s}B)\le \mathrm{tr}(XY^s).
$$

Equality holds exactly when $XY=0$. Theorem 1.2 gives the stronger estimate

$$
\mathrm{tr}(X^{1+s}B)+\frac{\lVert[X^{1+s/2},Y]\rVert_{\mathrm{HS}}^2}{24M^3}
\le s^s(1-s)^{1-s}\mathrm{tr}(XY^s).
$$

Here $M\gt0$ bounds the operator norm of $X+Y$, the brackets denote a commutator and the subscript HS denotes the Hilbert–Schmidt norm. The factor $s^s(1-s)^{1-s}$ is sharp. The stronger estimate has a different equality criterion, given in [Theorem 1.2](paper/sections/01-statements.tex).

[Original question, MO431996](https://mathoverflow.net/questions/431996/a-matrix-inequality) · [Proof outline](docs/proof-outline.md) · [History](HISTORY.md)

## Formal proof and scope

Lean proves Theorem 1.1 in full, including singular inputs and both directions of the equality criterion. It also proves the strict scalar logarithmic gap in Lemma 4.1 with denominator $24M^3$.

The formal development uses the finite complex matrix order and real spectral powers. The trace on the right is written in cyclic order. The spectral cutoff proof, matrix remainder, sharp coefficient and its equality criterion in Theorem 1.2 are paper results. The scalar gap alone does not entail the matrix theorem.

The [Lean guide](lean/README.md) explains the separation between the [independent statements](lean/Challenge.lean) and their solutions. The [machine-readable map](formalization.yaml) records 3 main targets and 17 additional audited declarations. The proof modules contain no placeholders.

Exact arithmetic verifies 5,940 resolvent comparisons and 3,320 tests of the half-power rank-one formula. The scalar gap is proved independently in Lean.

The original coefficient-one inequality follows from the sharper bound of Cheng and Liu. The present work supplies a direct resolvent proof, a formalization and a quantitative remainder. No priority claim is made for either coefficient.

## Reproduce the results

With Git, Python 3.10 or later, elan and either Tectonic or XeLaTeX, run the following from the repository root.

```sh
cd lean
lake exe cache get
cd ..
python scripts/verify_all.py
```

To run just the exact computations, use `python scripts/check_computations.py`. For individual checks, an offline Mathlib checkout or the source package, see the [reproduction guide](docs/reproducibility.md). A PDF build leaves the checked-in manuscript unchanged.

## Attribution and citation

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
