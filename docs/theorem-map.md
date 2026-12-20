# Theorem map

[Manuscript](../output/pdf/TraceTilting.pdf) · [Lean project](../lean/README.md) · [Machine-readable alignment](../formalization.yaml)

## The 12 compared statements

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) has proofs under the same names. [The comparator](../lean/comparator.json) allows no definition to change. The two environments are separate.

| Statement | Declaration and source |
| --- | --- |
| Lemma 4.1, strict logarithmic gap | [`TraceTiltingClaim.log_gap`](../lean/Solution.lean#L21) |
| Theorem 1.1, comparison with coefficient one | [`TraceTiltingClaim.inequality`](../lean/Solution.lean#L25) |
| Theorem 1.1, equality exactly for a zero product | [`TraceTiltingClaim.equality`](../lean/Solution.lean#L30) |
| Theorem 1.2, sharp comparison with a commutator term and both equality tests | [`TraceTiltingClaim.commutator_bound`](../lean/Solution.lean#L50) |
| Extension beyond the manuscript, iterated commutators and the integral remainder | [`TraceTiltingClaim.stability`](../lean/Solution.lean#L71) |
| Theorem 1.2, failure of every smaller leading coefficient at each positive cap | [`TraceTiltingClaim.optimal_coefficient`](../lean/Solution.lean#L105) |
| Proposition 2.1, comparison in the order of (2.1) and equality at one parameter | [`TraceTiltingClaim.resolvent`](../lean/Solution.lean#L112) |
| Lemma 3.1, weighted inequality (3.2) with normalization and integrability | [`TraceTiltingClaim.weighted_integral`](../lean/Solution.lean#L121) |
| Section 5, rank-one matrices, norm, traces, powers, strictness and endpoints | [`TraceTiltingClaim.matrix_example`](../lean/Solution.lean#L133) |
| Section 5, multiplication by the square root of r on both sides of (1.1) | [`TraceTiltingClaim.matrix_reduction`](../lean/Solution.lean#L153) |
| Section 5, scalar inequality and equality for all real parameters in range | [`TraceTiltingClaim.rank_one`](../lean/Solution.lean#L170) |
| Left to Solve mo-431996, the scalar sum for simultaneously diagonal matrices | [`TraceTiltingClaim.diagonal`](../lean/Solution.lean#L178) |

## Additional declarations

The [audit](../lean/audit.json) checks these 33 declarations for axiom use and includes them in kernel replay. The public statements above separate conclusions from particular proof steps.

| Statement | Declaration and source |
| --- | --- |
| Lemma 4.1, cubic lower bound for the hyperbolic sine | [`TraceGap.lower_sinh`](../lean/TraceTilting/LogGap.lean#L16) |
| Lemma 4.1, hyperbolic sine of the half log ratio | [`TraceGap.sinh_half_log`](../lean/TraceTilting/LogGap.lean#L23) |
| Lemma 4.1, scalar gap | [`TraceGap.log_gap`](../lean/TraceTilting/LogGap.lean#L35) |
| Section 2, quadratic form Cauchy–Schwarz | [`MO431996.q_cs`](../lean/TraceTilting/QuadraticForms.lean#L70) |
| Section 2, inverse form comparison | [`MO431996.q_inverse_cs`](../lean/TraceTilting/QuadraticForms.lean#L90) |
| Section 2, scalar comparison including its rigidity | [`MO431996.scalar_bound`](../lean/TraceTilting/QuadraticForms.lean#L98) |
| Section 2, a null quadratic form gives a null vector | [`MO431996.q_zero_vec`](../lean/TraceTilting/QuadraticForms.lean#L139) |
| Proposition 2.1, diagonal comparison | [`MO431996.diag_comparison`](../lean/TraceTilting/Resolvent.lean#L18) |
| Proposition 2.1, summation over an orthonormal basis | [`MO431996.sum_trace`](../lean/TraceTilting/Resolvent.lean#L99) |
| Proposition 2.1, trace comparison for resolvents | [`MO431996.resolvent_trace`](../lean/TraceTilting/Resolvent.lean#L152) |
| Section 2, fractional power representation | [`MO431996.kernel_repr`](../lean/TraceTilting/FractionalPowers.lean#L24) |
| Section 2, integration of the trace | [`MO431996.integrate_eq`](../lean/TraceTilting/FractionalPowers.lean#L40) |
| Section 2, comparison of the integral kernels | [`MO431996.kernel_le`](../lean/TraceTilting/FractionalPowers.lean#L103) |
| Section 2, vanishing contribution for a zero product | [`MO431996.right_zero`](../lean/TraceTilting/FractionalPowers.lean#L137) |
| Theorem 1.1, combined comparison and equality test | [`MO431996.comparison_iff`](../lean/TraceTilting/Equality.lean#L19) |
| Theorem 1.1, trace inequality | [`MO431996.mo431996`](../lean/TraceTilting/Equality.lean#L57) |
| Theorem 1.1, characterization of equality | [`MO431996.mo431996_equality`](../lean/TraceTilting/Equality.lean#L63) |
| Proof of Lemma 3.1 in congruent coordinates using the inverse of P + u X | [`TraceStrong.weighted`](../lean/TraceTilting/Strong/Cutoff.lean#L1042) |
| Proof of Section 4, finite corrections in the comparison of scalar means | [`TraceStrong.log_gap_ordered`](../lean/TraceTilting/Strong/Hierarchy.lean#L112) |
| Proof of Section 4, comparison with a finite sum of commutator terms | [`TraceStrong.matrix_gap`](../lean/TraceTilting/Strong/Hierarchy.lean#L217) |
| Proof of Extension of Lemma 3.1 with an additional nonnegative term | [`TraceStrong.weighted_stability`](../lean/TraceTilting/Strong/Energy.lean#L59) |
| Proof of Extended matrix estimate for singular inputs | [`TraceStrong.tilt_stable`](../lean/TraceTilting/Strong/Energy.lean#L311) |
| Proof of Equality with a finite sum of commutator terms | [`TraceStrong.hierarchy_equality`](../lean/TraceTilting/Strong/Equality.lean#L343) |
| Proof of Equality with the additional integral | [`TraceStrong.stable_equality`](../lean/TraceTilting/Strong/Equality.lean#L363) |
| Proof of Theorem 1.2, matrix estimate and both equality criteria | [`TraceStrong.theorem12`](../lean/TraceTilting/Strong/Equality.lean#L412) |
| Proof of Theorem 1.2, construction showing sharpness of the leading constant | [`TraceStrong.optimal`](../lean/TraceTilting/Strong/Equality.lean#L432) |
| Proof of Proposition 2.1, comparison in the order of (2.1) and equality at one parameter | [`TraceBridge.resolvent`](../lean/TraceTilting/Bridge.lean#L31) |
| Proof of Lemma 3.1, weighted inequality (3.2) with normalization and integrability | [`TraceBridge.weighted_integral`](../lean/TraceTilting/Weighted.lean#L63) |
| Proof of Section 5, rank-one matrices, norm, traces, powers, strictness and endpoints | [`TraceExamples.matrix_example`](../lean/TraceTilting/Rank.lean#L84) |
| Proof of Section 5, multiplication by the square root of r on both sides of (1.1) | [`TraceExamples.matrix_reduction`](../lean/TraceTilting/Rank.lean#L217) |
| Proof of Section 5, scalar inequality and equality for all real parameters in range | [`TraceExamples.rank_one`](../lean/TraceTilting/Examples.lean#L46) |
| Proof of Left to Solve mo-431996, the scalar sum for simultaneously diagonal matrices | [`TraceExamples.diagonal`](../lean/TraceTilting/Examples.lean#L18) |
| Proof of Section 1, derivation of the inequality of Theorem 1.1 from Theorem 1.2 | [`TraceBridge.from_sharp`](../lean/TraceTilting/Bridge.lean#L74) |

## Correspondence with the paper

The diagonal statement on Left to Solve assumes a common diagonal basis. Theorem 1.1 addresses general matrices and uses cyclicity of the trace. The formal proof of Theorem 1.2 uses a stronger quantitative estimate. It uses finite increments and a different limiting argument in place of some intermediate steps on paper. The computations are independent exact tests.

The Lean order on complex numbers compares real parts and requires equal imaginary parts. The proof checks reality for the two traces in Theorem 1.2. In Lemma 3.1, congruence by the square root of X converts the inverse of P + u X to the resolvent in (3.2). The [additional stability terms](stability.md) go beyond the manuscript.

The [finite checks](../computations/README.md) use rational arithmetic. The number of test cases is a computation, independent of the formal proof of the universal statements. See the [verification record](../verification/README.md).
