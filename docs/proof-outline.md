# Proof outline

[Read the manuscript](../output/pdf/TraceTilting.pdf) · [Original question](https://mathoverflow.net/questions/431996/a-matrix-inequality) · [Declaration index](theorem-map.md)

Let $A,B,C$ be positive semidefinite complex matrices with $A+B=I$. Put $X=CAC$ and $Y=CBC$. For $0<s<1$,

$$
\mathrm{tr}(X^{1+s}B)\le \mathrm{tr}(XY^s).
$$

Equality holds exactly when $XY=0$. Theorem 1.2 gives the stronger estimate

$$
\mathrm{tr}(X^{1+s}B)+\frac{\lVert[X^{1+s/2},Y]\rVert_{\mathrm{HS}}^2}{24M^3}
\le s^s(1-s)^{1-s}\mathrm{tr}(XY^s).
$$

Here $M\gt0$ bounds the operator norm of $X+Y$, the brackets denote a commutator and the subscript HS denotes the Hilbert–Schmidt norm. The factor $s^s(1-s)^{1-s}$ is sharp. The stronger estimate has a different equality criterion, given in [Theorem 1.2](../paper/sections/01-statements.tex).

## Argument

1. Section 2 applies Cauchy–Schwarz to positive quadratic forms and their inverses. The scalar comparison on eigenvectors yields a trace inequality for each positive resolvent parameter.

2. Integrating the resolvent inequalities gives the spectral power inequality. The equality case forces the product of the two positive compressions to vanish.

3. Sections 3 and 4 use spectral cutoffs and a positive mixture of scalar resolvents. A strict gap for the logarithmic mean measures the off-diagonal contribution. The matrix steps of this second argument are on paper.

## Source sections

- [1. Two trace comparisons](../paper/sections/01-statements.tex)
- [2. The coefficient-one inequality](../paper/sections/02-resolvents.tex)
- [3. An estimate by spectral cutoffs](../paper/sections/03-spectral-cutoff.tex)
- [4. The logarithmic mean and the remainder](../paper/sections/04-commutator.tex)
- [5. A rank-one example and formal verification](../paper/sections/05-verification.tex)

## Checking the result

Exact arithmetic verifies 5,940 resolvent comparisons and 3,320 tests of the half-power rank-one formula. The scalar gap is proved independently in Lean.

The formal development uses the finite complex matrix order and real spectral powers. The trace on the right is written in cyclic order. The spectral cutoff proof, matrix remainder, sharp coefficient and its equality criterion in Theorem 1.2 are paper results. The scalar gap alone does not entail the matrix theorem.

The [replication programs](../computations/README.md) document their inputs and methods. See [reproduction](reproducibility.md) for the checks on the Lean development and manuscript.
