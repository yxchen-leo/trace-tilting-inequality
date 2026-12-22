# A trace inequality for positive matrices and a commutator remainder

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/trace-tilting-inequality/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/output/pdf/TraceTilting.pdf) · [Complete development](https://github.com/yxchen-leo/trace-tilting-inequality/tree/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/theorem-map.md)

For positive semidefinite matrices A, B and C with A+B=I, put X=CAC and Y=CBC. The sharp trace inequality of Cheng and Liu admits a commutator remainder. We characterize equality for all ranks and prove the coefficient-one inequality by a direct resolvent argument.

Let $A,B,C$ be positive semidefinite complex matrices with $A+B=I$. Put $X=CAC$ and $Y=CBC$. For $0<s<1$,

$$
\mathrm{tr}(X^{1+s}B)\le \mathrm{tr}(XY^s).
$$

Equality holds exactly when $XY=0$. Theorem 1.2 gives the stronger estimate

$$
\mathrm{tr}(X^{1+s}B)+\frac{\lVert[X^{1+s/2},Y]\rVert_{\mathrm{HS}}^2}{24M^3}
\le s^s(1-s)^{1-s}\mathrm{tr}(XY^s).
$$

Here $M\gt0$ bounds the operator norm of $X+Y$, the brackets denote a commutator and the subscript HS denotes the Hilbert–Schmidt norm. The factor $s^s(1-s)^{1-s}$ is sharp. The stronger estimate has a different equality criterion, given in [Theorem 1.2](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/paper/sections/01-statements.tex).

[Original question, MO431996](https://mathoverflow.net/questions/431996/a-matrix-inequality) · [Proof outline](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/docs/proof-outline.md) · [History](https://github.com/yxchen-leo/trace-tilting-inequality/blob/5c1f2587146a71fe2c2ab74c0e80ff73b3a7a603/HISTORY.md)

The catalogue statement assumes a common diagonal basis. The main inequality and the commutator estimate hold without this restriction. The logarithmic gap, rank correction and the strict remainder have separate statements.

## Compared statements

- `TraceTiltingClaim.log_gap`. Lemma 4.1, strict logarithmic gap.
- `TraceTiltingClaim.inequality`. Theorem 1.1, comparison with coefficient one.
- `TraceTiltingClaim.equality`. Theorem 1.1, equality exactly for a zero product.
- `TraceTiltingClaim.commutator_bound`. Theorem 1.2, sharp comparison with a commutator term and both equality tests.
- `TraceTiltingClaim.stability`. Extension beyond the manuscript, iterated commutators and the integral remainder.
- `TraceTiltingClaim.optimal_coefficient`. Theorem 1.2, failure of every smaller leading coefficient at each positive cap.
- `TraceTiltingClaim.resolvent`. Proposition 2.1, comparison in the order of (2.1) and equality at one parameter.
- `TraceTiltingClaim.weighted_integral`. Lemma 3.1, weighted inequality (3.2) with normalization and integrability.
- `TraceTiltingClaim.matrix_example`. Section 5, rank-one matrices, norm, traces, powers, strictness and endpoints.
- `TraceTiltingClaim.matrix_reduction`. Section 5, multiplication by the square root of r on both sides of (1.1).
- `TraceTiltingClaim.rank_one`. Section 5, scalar inequality and equality for all real parameters in range.
- `TraceTiltingClaim.diagonal`. Left to Solve mo-431996, the scalar sum for simultaneously diagonal matrices.
- `TraceTiltingClaim.diagonal_trace`. Equation (2.2). The trace comparison before cyclic rearrangement, with the necessary condition for equality.
- `TraceTiltingClaim.spectral_resolvents`. Equation (3.1). Two matrix-valued resolvent integrals for a positive definite matrix, including convergence and normalization.
- `TraceTiltingClaim.cutoff_derivative`. Equation (3.3). Derivative of the integral between spectral cutoffs, in an eigenbasis of X.
- `TraceTiltingClaim.cutoff_sign`. Equation (3.3). Each summand is nonnegative, including at the lower endpoint.
- `TraceTiltingClaim.cutoff_order`. Equation (3.4). Both Loewner inequalities, valid for any positive semidefinite E.
- `TraceTiltingClaim.resolvent_derivative`. Section 3, Step 3. Derivative of one diagonal entry after subtraction and division by u.
- `TraceTiltingClaim.cutoff_row`. Equation (3.5). The integrated lower bound for one column and any common upper endpoint.
- `TraceTiltingClaim.trace_kernel`. Equation (4.2). Convergence and eigenbasis expansion for every nonnegative mixture parameter.
- `TraceTiltingClaim.reciprocal_means`. Equation (4.3). Equality of the two scalar integrals, including the diagonal value and strictness off the diagonal.
- `TraceTiltingClaim.logarithmic_step`. Equations (4.4) and (4.5). The two trace comparisons and the commutator lower bound.
- `TraceTiltingClaim.exchange_identity`. Section 4, Step 1. The exact sum of squares for the second trace comparison.
- `TraceTiltingClaim.spectral_commutator`. Equation (4.5). The spectral sum equals the squared Hilbert–Schmidt norm and the two commutators agree.
- `TraceTiltingClaim.strict_remainder`. Equation (4.5). The remainder is strictly larger than the quadratic correction when the commutator is nonzero.
- `TraceTiltingClaim.mixture_bounds`. Equations (4.6) and (4.7). Both mixture bounds and the terminal integral, with the original weight and normalization.
- `TraceTiltingClaim.rational_resolvent`. Section 5. Resolvent inequality and equality test on all admissible rational inputs, expressed as matrix traces.
- `TraceTiltingClaim.rank_rational`. Section 5. The exact rational rank-one inequality and the two equality cases on the finite grid.

The Left to Solve statement assumes a common diagonal basis. Theorem 1.1 treats the full matrix question. In Section 3 Lean proves the derivative between consecutive eigenvalues and the integrated column estimate separately. The proof of the weighted estimate uses finite increments. In Section 4 the proof passes from the reciprocal parameter to the printed integrals and recovers strictness from the next commutator term. The finite calculations are independent of the universal comparisons. Expository transitions and historical attributions are outside the comparison.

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
