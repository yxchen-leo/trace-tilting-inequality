# Theorem map

[Manuscript](../output/pdf/TraceTilting.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Theorem 1.1 in full, including singular inputs and both directions of the equality criterion. Lemma 4.1 gives the strict scalar logarithmic gap with denominator 24 M³.

## Independent targets

[Challenge.lean](../lean/Challenge.lean) specifies 3 obligations. It imports Mathlib only. The corresponding declarations below are the proofs in [Solution.lean](../lean/Solution.lean). The checker compares types and referenced definitions in separate environments. The [configuration](../lean/comparator.json) permits no changes to definitions.

| Paper statement or proof step | Declaration and source |
| --- | --- |
| Lemma 4.1, strict logarithmic gap | [`TraceTiltingClaim.log_gap`](../lean/Solution.lean#L21) |
| Theorem 1.1, comparison with coefficient one | [`TraceTiltingClaim.inequality`](../lean/Solution.lean#L25) |
| Theorem 1.1, equality exactly for a zero product | [`TraceTiltingClaim.equality`](../lean/Solution.lean#L30) |

## Other audited declarations

Each of these 17 declarations is also checked for its axioms and included in the exported solution. A reference to a section identifies the part of the argument that the declaration supports. It does not imply that all text or calculations in that section have been formalized.

| Paper statement or proof step | Declaration and source |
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

## Scope and separate calculations

The formal development uses the finite complex matrix order and real spectral powers. The trace on the right is written in cyclic order. The spectral cutoff proof, matrix remainder, sharp coefficient and its equality criterion in Theorem 1.2 are paper results. The scalar gap alone does not entail the matrix theorem.

| Paper material | How to check it |
| --- | --- |
| Lemma 3.1 and Theorem 1.2 | Spectral cutoffs, the optimal factor, the matrix remainder and its equality cases are proved in the paper. Only the scalar Lemma 4.1 is formalized from this argument. |
| Section 5, examples | The rank-one identity and the independent finite calculations are outside the proof graph. |

Exact arithmetic verifies 5,940 resolvent comparisons and 3,320 tests of the half-power rank-one formula. The scalar gap is proved independently in Lean.

See [computation notes](../computations/README.md) and the [verification record](../verification/README.md).
