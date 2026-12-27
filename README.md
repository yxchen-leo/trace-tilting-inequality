# A trace inequality for positive matrices and a commutator remainder

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/trace-tilting-inequality/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/output/pdf/TraceTilting.pdf) · [Complete development](https://github.com/yxchen-leo/trace-tilting-inequality/tree/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/theorem-map.md)

Let $A,B,C$ be positive semidefinite complex matrices with $A+B=I$. Put $X=CAC$ and $Y=CBC$. For $0<s<1$,

$$
\mathrm{tr}(X^{1+s}B)\le \mathrm{tr}(XY^s).
$$

Equality holds exactly when $XY=0$. Theorem 1.2 gives the stronger estimate

$$
\mathrm{tr}(X^{1+s}B)+\frac{\lVert[X^{1+s/2},Y]\rVert_{\mathrm{HS}}^2}{24M^3}
\le s^s(1-s)^{1-s}\mathrm{tr}(XY^s).
$$

Here $M>0$ is any upper bound on the operator norm of $X+Y=C^2$. Write $[U,V]=UV-VU$ and $\lVert U\rVert_{\mathrm{HS}}^2=\mathrm{tr}(U^*U)$. In the sharp inequality, both with and without the displayed correction, equality holds exactly when $X$ and $Y$ commute and every joint eigenvalue pair $(x,y)$ satisfies $xy=0$ or $sy=(1-s)x$. The same criterion covers singular matrices.

[Cheng and Liu, Proposition 5](https://arxiv.org/pdf/2610.39598#page=4) proved the inequality without the commutator term, the optimal leading coefficient and the equality criterion for positive definite inputs. In their formula (13) use the pair $X^{1+s},Y^{1+s}$ and $\alpha=1/(1+s)$, taking the inverse on the support of $X+Y$. The [paper](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/paper/sections/01-statements.tex) explains the compression to the range of $C$. Here the coefficient $s^s(1-s)^{1-s}$ is optimal for every positive cap in every positive dimension. Whether $1/24$ can be improved remains open in this work.

The [stability theorem](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/stability.md) goes beyond the paper. For every $N\ge 0$ it retains $N$ iterated commutator terms and a convergent nonnegative double integral with the same equality test. Its first commutator term for $N\ge 1$ is precisely the displayed correction.

[Original question, MO431996](https://mathoverflow.net/questions/431996/a-matrix-inequality) · [Proof outline](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/proof-outline.md) · [History](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/HISTORY.md)

## The 28 comparison targets

The [earlier comparison](https://github.com/yxchen-leo/trace-tilting-inequality/blob/f612a79e59f215e295ce0cbb3816320b5097c249/lean/comparator.json) selected items 4–6. This list follows the full v1.2.0 configuration. Each declaration in the table is in the namespace `TraceTiltingClaim`. The [audit inventory](lean/audit.json) covers 78 further declarations.

| No. | Statement | Scope | Proof |
| --- | --- | --- | --- |
| 1 | [`log_gap`](lean/Challenge.lean#L21) | Lemma 4.1. Strict logarithmic gap when 0 < b < a ≤ M. | [Lean](lean/Solution.lean#L21) |
| 2 | [`inequality`](lean/Challenge.lean#L25) | Theorem 1.1. Coefficient-one bound for arbitrary finite complex positive semidefinite matrices. | [Lean](lean/Solution.lean#L25) |
| 3 | [`equality`](lean/Challenge.lean#L30) | Theorem 1.1. Equality in the coefficient-one bound exactly when XY = 0. | [Lean](lean/Solution.lean#L30) |
| 4 | [`commutator_bound`](lean/Challenge.lean#L50) | Theorem 1.2. Sharp bound with a commutator correction and both sharp equality criteria. | [Lean](lean/Solution.lean#L50) |
| 5 | [`stability`](lean/Challenge.lean#L70) | Beyond the paper. Iterated commutators, an integrable remainder and equality for every truncation order. | [Lean](lean/Solution.lean#L71) |
| 6 | [`optimal_coefficient`](lean/Challenge.lean#L99) | Theorem 1.2. Counterexample to each smaller leading coefficient at every positive cap in every nonzero dimension. | [Lean](lean/Solution.lean#L105) |
| 7 | [`resolvent`](lean/Challenge.lean#L106) | Proposition 2.1. Resolvent comparison for every positive parameter. Equality at one such parameter forces XY = 0. | [Lean](lean/Solution.lean#L112) |
| 8 | [`weighted_integral`](lean/Challenge.lean#L115) | Lemma 3.1. Weighted integral estimate for positive definite X and P, including integrability and normalization. | [Lean](lean/Solution.lean#L121) |
| 9 | [`matrix_example`](lean/Challenge.lean#L127) | Section 5. Rank-one matrices for real p > 0 and 0 ≤ q ≤ p, including both endpoints. | [Lean](lean/Solution.lean#L133) |
| 10 | [`matrix_reduction`](lean/Challenge.lean#L147) | Section 5. Exact reduction at s = 1/2 after multiplication by the square root of r. | [Lean](lean/Solution.lean#L153) |
| 11 | [`rank_one`](lean/Challenge.lean#L164) | Section 5. Rank-one inequality for all real p > 0 and 0 ≤ q ≤ p, with equality exactly at the endpoints. | [Lean](lean/Solution.lean#L170) |
| 12 | [`diagonal`](lean/Challenge.lean#L172) | Left to Solve mo-431996. Scalar sums for a common diagonal basis. | [Lean](lean/Solution.lean#L178) |
| 13 | [`diagonal_trace`](lean/Challenge.lean#L182) | Equation (2.2). The trace comparison before cyclic rearrangement, with the necessary condition for equality. | [Lean](lean/Solution.lean#L188) |
| 14 | [`spectral_resolvents`](lean/Challenge.lean#L195) | Equation (3.1). Two matrix-valued resolvent integrals for a positive definite matrix, including convergence and normalization. | [Lean](lean/Solution.lean#L201) |
| 15 | [`cutoff_derivative`](lean/Challenge.lean#L206) | Equation (3.3). Derivative of the normalized integral at positive cutoffs outside the spectrum. | [Lean](lean/Solution.lean#L212) |
| 16 | [`cutoff_sign`](lean/Challenge.lean#L222) | Equation (3.3). Nonnegativity for 0 < y ≤ t < x and s > 0. | [Lean](lean/Solution.lean#L228) |
| 17 | [`cutoff_order`](lean/Challenge.lean#L228) | Equation (3.4). Both Loewner inequalities, valid for any positive semidefinite E. | [Lean](lean/Solution.lean#L234) |
| 18 | [`resolvent_derivative`](lean/Challenge.lean#L237) | Section 3. Derivative of a resolvent entry at positive cutoffs outside the spectrum. | [Lean](lean/Solution.lean#L243) |
| 19 | [`cutoff_row`](lean/Challenge.lean#L247) | Equation (3.5). The integrated lower bound for one column and any common upper endpoint. | [Lean](lean/Solution.lean#L253) |
| 20 | [`trace_kernel`](lean/Challenge.lean#L260) | Equation (4.2). Convergence and eigenbasis expansion for every nonnegative mixture parameter. | [Lean](lean/Solution.lean#L266) |
| 21 | [`reciprocal_means`](lean/Challenge.lean#L274) | Equation (4.3). Equality of the two scalar integrals, including the diagonal value and strictness off the diagonal. | [Lean](lean/Solution.lean#L280) |
| 22 | [`logarithmic_step`](lean/Challenge.lean#L284) | Equations (4.4) and (4.5). The two trace comparisons and the commutator lower bound. | [Lean](lean/Solution.lean#L290) |
| 23 | [`exchange_identity`](lean/Challenge.lean#L300) | Section 4, Step 1. The exact sum of squares for the second trace comparison. | [Lean](lean/Solution.lean#L306) |
| 24 | [`spectral_commutator`](lean/Challenge.lean#L310) | Equation (4.5). The spectral sum equals the squared Hilbert–Schmidt norm and the two commutators agree. | [Lean](lean/Solution.lean#L316) |
| 25 | [`strict_remainder`](lean/Challenge.lean#L321) | Equation (4.5). Strict correction for positive definite S and Hermitian W with nonzero commutator. | [Lean](lean/Solution.lean#L327) |
| 26 | [`mixture_bounds`](lean/Challenge.lean#L332) | Equations (4.6) and (4.7). Both mixture bounds and the terminal integral, with the original weight and normalization. | [Lean](lean/Solution.lean#L338) |
| 27 | [`rational_resolvent`](lean/Challenge.lean#L350) | Section 5. Resolvent comparison and equality test on the specified finite rational grid. | [Lean](lean/Solution.lean#L356) |
| 28 | [`rank_rational`](lean/Challenge.lean#L368) | Section 5. Exact rank-one inequality and equality on the integer grid 1 ≤ p ≤ 80, 0 ≤ q ≤ p. | [Lean](lean/Solution.lean#L374) |

The [Left to Solve statement](https://lefttosolve.com/p/mo-431996) assumes a common diagonal basis. Theorem 1.1 treats the full matrix question. In Section 3 Lean proves the derivative between consecutive eigenvalues and the integrated column estimate separately. The proof of the weighted estimate uses finite increments. In Section 4 the proof passes from the reciprocal parameter to the printed integrals and recovers strictness from the next commutator term. The finite calculations are independent of the universal comparisons. Expository transitions and historical attributions are outside the comparison.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 28 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
