# A trace inequality for positive matrices and a commutator remainder

**Chen Yanxi** · Manuscript dated 16 December 2026 · Revised 22 December 2026 · 9 pages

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

Theorem 1.1 answers [MathOverflow 431996](https://mathoverflow.net/questions/431996/a-matrix-inequality) for arbitrary finite complex positive semidefinite matrices. Its direct proof uses a resolvent comparison. The [Left to Solve statement](https://lefttosolve.com/p/mo-431996) sums scalar inequalities over a common diagonal basis. The [maintainer's reply](https://github.com/lefttosolve2/open-math-agents/issues/292241#issuecomment-7865665737) explains the difference. Both formulations have separate Lean proofs here.

[Cheng and Liu, Proposition 5](https://arxiv.org/pdf/2610.39598#page=4) established the sharp coefficient and the inequality without the remainder. This manuscript quantifies the gap by a commutator and gives the equality criterion for all ranks. The optimality assertion concerns the leading coefficient. The proof leaves open whether the remainder constant $1/24$ can be increased.

The [theorem map](docs/theorem-map.md) links every numbered result and equation to the independent statement and its proof. It covers the cutoff derivative, the two matrix integrals, the spectral sum for the commutator and the mixture bounds in the original variable. It also identifies a stronger [estimate with iterated commutators](docs/stability.md) beyond the paper. The [independent statements](lean/Challenge.lean) contain 28 proof obligations. Their [solutions](lean/Solution.lean) use no placeholders. The [audit](lean/audit.json) lists 78 further declarations.

The [exact computations](computations/README.md) check 5,940 resolvent comparisons and 3,320 instances of the rank-one formula. Lean independently verifies the grids, the rational comparisons and their equality cases. The rank-one calculation also holds for continuous real parameters in the stated ranges.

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

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. OpenAI Codex (`gpt-6.3-astra`) assisted with this revision. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
