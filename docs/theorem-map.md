# Theorem map

[Manuscript](../output/pdf/TraceTilting.pdf) · [Lean project](../lean/README.md) · [Machine-readable alignment](../formalization.yaml) · [Verification record](../verification/README.md)

## What the comparison covers

The tables below give a [separate statement](../lean/Challenge.lean) and a [proof](../lean/Solution.lean) for each of the 28 targets. The challenge imports only Mathlib. [The comparator](../lean/comparator.json) allows no definition to change. A target may cover more than one equation. Some equations have several targets.

Theorem 1.1 treats arbitrary finite complex matrices under the stated positivity and sum hypotheses. The [catalogue statement](https://lefttosolve.com/p/mo-431996) uses a common diagonal basis. It has its own declaration. The order on complex numbers in Theorem 1.1 compares real parts and requires equal imaginary parts. The two traces are real.

For Lemma 3.1 the formal proof uses finite increments. The proofs of (3.3) and (3.5) also verify the derivative and integral bound used on paper. The bound in (3.5) holds with any common upper endpoint. Section 4 uses the reciprocal parameter in the formal proof. The comparison for (4.6) and (4.7) restores the integral in the printed variable, including its weight and normalizing constant. The proof of strictness in (4.5) uses the next term of the [commutator estimate](stability.md).

The finite checks in Section 5 have separate claims for the admissible inputs and the counts. The general rank-one proof handles real parameters. The Python calculation remains independently reproducible. These correspondences concern results and formulas. Individual prose steps and references to other work are outside the comparison.

## [Section 1 · Two trace comparisons](../paper/sections/01-statements.tex)

| Reference | Independent statement | Proof |
| --- | --- | --- |
| Theorem 1.1 | [Challenge, line 25](../lean/Challenge.lean#L25) | [`TraceTiltingClaim.inequality`](../lean/Solution.lean#L25) |
| Theorem 1.1 | [Challenge, line 30](../lean/Challenge.lean#L30) | [`TraceTiltingClaim.equality`](../lean/Solution.lean#L30) |
| Theorem 1.2 and (1.1) | [Challenge, line 50](../lean/Challenge.lean#L50) | [`TraceTiltingClaim.commutator_bound`](../lean/Solution.lean#L50) |
| Theorem 1.2 and (1.1) | [Challenge, line 99](../lean/Challenge.lean#L99) | [`TraceTiltingClaim.optimal_coefficient`](../lean/Solution.lean#L105) |

## [Section 2 · The coefficient-one inequality](../paper/sections/02-resolvents.tex)

| Reference | Independent statement | Proof |
| --- | --- | --- |
| Proposition 2.1 and (2.1) | [Challenge, line 106](../lean/Challenge.lean#L106) | [`TraceTiltingClaim.resolvent`](../lean/Solution.lean#L112) |
| (2.2) | [Challenge, line 182](../lean/Challenge.lean#L182) | [`TraceTiltingClaim.diagonal_trace`](../lean/Solution.lean#L188) |

## [Section 3 · An estimate by spectral cutoffs](../paper/sections/03-spectral-cutoff.tex)

| Reference | Independent statement | Proof |
| --- | --- | --- |
| (3.1) | [Challenge, line 195](../lean/Challenge.lean#L195) | [`TraceTiltingClaim.spectral_resolvents`](../lean/Solution.lean#L201) |
| Lemma 3.1 and (3.2) | [Challenge, line 115](../lean/Challenge.lean#L115) | [`TraceTiltingClaim.weighted_integral`](../lean/Solution.lean#L121) |
| (3.3) | [Challenge, line 206](../lean/Challenge.lean#L206) | [`TraceTiltingClaim.cutoff_derivative`](../lean/Solution.lean#L212) |
| (3.3) | [Challenge, line 222](../lean/Challenge.lean#L222) | [`TraceTiltingClaim.cutoff_sign`](../lean/Solution.lean#L228) |
| (3.4) and its diagonal derivative | [Challenge, line 228](../lean/Challenge.lean#L228) | [`TraceTiltingClaim.cutoff_order`](../lean/Solution.lean#L234) |
| (3.4) and its diagonal derivative | [Challenge, line 237](../lean/Challenge.lean#L237) | [`TraceTiltingClaim.resolvent_derivative`](../lean/Solution.lean#L243) |
| (3.5) | [Challenge, line 247](../lean/Challenge.lean#L247) | [`TraceTiltingClaim.cutoff_row`](../lean/Solution.lean#L253) |

## [Section 4 · The logarithmic mean and the remainder](../paper/sections/04-commutator.tex)

| Reference | Independent statement | Proof |
| --- | --- | --- |
| Lemma 4.1 and (4.1) | [Challenge, line 21](../lean/Challenge.lean#L21) | [`TraceTiltingClaim.log_gap`](../lean/Solution.lean#L21) |
| (4.2) | [Challenge, line 260](../lean/Challenge.lean#L260) | [`TraceTiltingClaim.trace_kernel`](../lean/Solution.lean#L266) |
| (4.3) | [Challenge, line 274](../lean/Challenge.lean#L274) | [`TraceTiltingClaim.reciprocal_means`](../lean/Solution.lean#L280) |
| (4.4) | [Challenge, line 284](../lean/Challenge.lean#L284) | [`TraceTiltingClaim.logarithmic_step`](../lean/Solution.lean#L290) |
| (4.4) | [Challenge, line 300](../lean/Challenge.lean#L300) | [`TraceTiltingClaim.exchange_identity`](../lean/Solution.lean#L306) |
| (4.5) | [Challenge, line 310](../lean/Challenge.lean#L310) | [`TraceTiltingClaim.spectral_commutator`](../lean/Solution.lean#L316) |
| (4.5) | [Challenge, line 321](../lean/Challenge.lean#L321) | [`TraceTiltingClaim.strict_remainder`](../lean/Solution.lean#L327) |
| (4.6) and (4.7) | [Challenge, line 332](../lean/Challenge.lean#L332) | [`TraceTiltingClaim.mixture_bounds`](../lean/Solution.lean#L338) |

## [Section 5 · A rank-one example and formal verification](../paper/sections/05-verification.tex)

| Reference | Independent statement | Proof |
| --- | --- | --- |
| Rank-one example | [Challenge, line 127](../lean/Challenge.lean#L127) | [`TraceTiltingClaim.matrix_example`](../lean/Solution.lean#L133) |
| Rank-one example | [Challenge, line 147](../lean/Challenge.lean#L147) | [`TraceTiltingClaim.matrix_reduction`](../lean/Solution.lean#L153) |
| Rank-one example | [Challenge, line 164](../lean/Challenge.lean#L164) | [`TraceTiltingClaim.rank_one`](../lean/Solution.lean#L170) |
| The two finite tests | [Challenge, line 350](../lean/Challenge.lean#L350) | [`TraceTiltingClaim.rational_resolvent`](../lean/Solution.lean#L356) |
| The two finite tests | [Challenge, line 368](../lean/Challenge.lean#L368) | [`TraceTiltingClaim.rank_rational`](../lean/Solution.lean#L374) |

## Other statements

| Reference | Independent statement | Proof |
| --- | --- | --- |
| Left to Solve | [Challenge, line 172](../lean/Challenge.lean#L172) | [`TraceTiltingClaim.diagonal`](../lean/Solution.lean#L178) |
| Extension beyond the paper | [Challenge, line 70](../lean/Challenge.lean#L70) | [`TraceTiltingClaim.stability`](../lean/Solution.lean#L71) |

## Supporting declarations

[The audit](../lean/audit.json) adds 78 declarations to the axiom check and kernel replay. The [axiom reports](../verification/lean.log) use the exact declaration names below.

| Statement or proof step | Declaration |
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
| Section 5, matrix product in entry form | [`TraceTable.M.mul_mat`](../lean/TraceTilting/FiniteChecks.lean#L31) |
| Section 5, the two-by-two determinant | [`TraceTable.M.det_mat`](../lean/TraceTilting/FiniteChecks.lean#L34) |
| Section 5, adjugate in entry form | [`TraceTable.M.adj_mat`](../lean/TraceTilting/FiniteChecks.lean#L37) |
| Section 5, trace in entry form | [`TraceTable.M.tr_mat`](../lean/TraceTilting/FiniteChecks.lean#L40) |
| Section 5, recognizing a zero matrix | [`TraceTable.M.mat_zero`](../lean/TraceTilting/FiniteChecks.lean#L43) |
| Section 5, integer denominator matrix for a rational shift | [`TraceTable.M.den_mat`](../lean/TraceTilting/FiniteChecks.lean#L58) |
| Section 5, inverse via adjugate and determinant | [`TraceTable.M.inv_formula`](../lean/TraceTilting/FiniteChecks.lean#L65) |
| Section 5, the scaled congruence C A C | [`TraceTable.M.congr`](../lean/TraceTilting/FiniteChecks.lean#L75) |
| Section 5, the scaled complement I − A | [`TraceTable.M.comp`](../lean/TraceTilting/FiniteChecks.lean#L79) |
| Section 5, the zero product after removing scale factors | [`TraceTable.M.prod_zero`](../lean/TraceTilting/FiniteChecks.lean#L84) |
| Section 5, the first trace with a positive denominator | [`TraceTable.left_trace`](../lean/TraceTilting/FiniteChecks.lean#L88) |
| Section 5, the second trace with a positive denominator | [`TraceTable.right_trace`](../lean/TraceTilting/FiniteChecks.lean#L96) |
| Section 5, the Boolean comparison of matrix entries | [`TraceTable.M.eqb`](../lean/TraceTilting/FiniteChecks.lean#L104) |
| Section 5, zero total failures imply no failure at any member | [`TraceTable.sum_ok`](../lean/TraceTilting/FiniteChecks.lean#L110) |
| Section 5, the grid result applies to every allowed triple | [`TraceTable.every_check`](../lean/TraceTilting/FiniteChecks.lean#L129) |
| Section 5, recovering positivity, comparison and equality from the integer test | [`TraceTable.valid`](../lean/TraceTilting/FiniteChecks.lean#L139) |
| Section 5, cancelling the common positive factors | [`TraceTable.fraction_test`](../lean/TraceTilting/FiniteChecks.lean#L151) |
| Section 5, translating the test to a pair of traces over the rationals | [`TraceTable.checked_traces`](../lean/TraceTilting/FiniteChecks.lean#L163) |
| Section 5, both inequalities and the exact equality test for every rational input on the grid | [`TraceTable.finite_resolvent`](../lean/TraceTilting/FiniteChecks.lean#L184) |
| Section 5, integer coordinate ranges in the symmetric grid | [`TraceTable.symmetric_mem`](../lean/TraceTilting/FiniteChecks.lean#L197) |
| Section 5, all bounds on A and the two determinant tests for A and I − A | [`TraceTable.admissible_a`](../lean/TraceTilting/FiniteChecks.lean#L207) |
| Section 5, all bounds on C and the determinant test | [`TraceTable.admissible_c`](../lean/TraceTilting/FiniteChecks.lean#L215) |
| Section 5, nonnegative binary quadratic forms including a zero diagonal | [`TraceTable.form_iff`](../lean/TraceTilting/FiniteChecks.lean#L224) |
| Section 5, zero failures for every allowed integer pair | [`TraceTable.rank_each`](../lean/TraceTilting/FiniteChecks.lean#L251) |
| Section 5, the cleared scalar comparison and its equality criterion for all 3,320 inputs | [`TraceTable.rank_scalar`](../lean/TraceTilting/FiniteChecks.lean#L259) |
| Section 5, no repetitions in the two matrix lists or in the three shifts | [`TraceTable.distinct_inputs`](../lean/TraceTilting/FiniteChecks.lean#L283) |
| Section 5, the displayed scalar inequality and equality cases after restoring denominators | [`TraceTable.rank_rational`](../lean/TraceTilting/FiniteChecks.lean#L288) |
| Section 5, exactly 45 choices for A and 44 for C | [`TraceTable.populations`](../lean/TraceTilting/FiniteTables.lean#L115) |
| Section 5, 5,940 resolvent tests with zero failures, 717 equalities and 2,736 noncommuting cases | [`TraceTable.resolvent_count`](../lean/TraceTilting/FiniteTables.lean#L118) |
| Section 5, 3,320 rank-one tests with zero failures, 160 equalities and 3,160 noncommuting cases | [`TraceTable.rank_count`](../lean/TraceTilting/FiniteTables.lean#L121) |
| Equation (3.1). Two matrix-valued resolvent integrals for a positive definite matrix, including convergence and normalization. | [`TraceBridge.spectral_resolvents`](../lean/TraceTilting/Spectral.lean#L64) |
| Equation (3.4). Both Loewner inequalities, valid for any positive semidefinite E. | [`TraceBridge.cutoff_order`](../lean/TraceTilting/Spectral.lean#L115) |
| Equation (4.3). Equality of the two scalar integrals, including the diagonal value and strictness off the diagonal. | [`TraceBridge.reciprocal_means`](../lean/TraceTilting/Spectral.lean#L144) |
| Equation (4.2). Convergence and eigenbasis expansion for every nonnegative mixture parameter. | [`TraceBridge.trace_kernel`](../lean/TraceTilting/Spectral.lean#L173) |
| Equations (4.4) and (4.5). The two trace comparisons and the commutator lower bound. | [`TraceBridge.logarithmic_step`](../lean/TraceTilting/Spectral.lean#L204) |
| Equation (4.5). The remainder is strictly larger than the quadratic correction when the commutator is nonzero. | [`TraceBridge.strict_remainder`](../lean/TraceTilting/Spectral.lean#L241) |
| Section 3, Step 3. Derivative of one diagonal entry after subtraction and division by u. | [`TraceBridge.resolvent_derivative`](../lean/TraceTilting/Differentiation.lean#L161) |
| Equation (3.3). Derivative of the integral between spectral cutoffs, in an eigenbasis of X. | [`TraceBridge.cutoff_derivative`](../lean/TraceTilting/Differentiation.lean#L311) |
| Equation (3.3). Each summand is nonnegative, including at the lower endpoint. | [`TraceBridge.cutoff_sign`](../lean/TraceTilting/Differentiation.lean#L340) |
| Equation (3.5). The integrated lower bound for one column and any common upper endpoint. | [`TraceBridge.cutoff_row`](../lean/TraceTilting/IntegratedRow.lean#L119) |
| Equations (4.6) and (4.7). Both mixture bounds and the terminal integral, with the original weight and normalization. | [`TraceBridge.mixture_bounds`](../lean/TraceTilting/Mixture.lean#L80) |
| Equation (2.2). The trace comparison before cyclic rearrangement, with the necessary condition for equality. | [`TraceBridge.diagonal_trace`](../lean/TraceTilting/Diagonal.lean#L27) |
| Equation (4.5). The spectral sum equals the squared Hilbert–Schmidt norm and the two commutators agree. | [`TraceBridge.spectral_commutator`](../lean/TraceTilting/Diagonal.lean#L76) |
| Section 4, Step 1. The exact sum of squares for the second trace comparison. | [`TraceBridge.exchange_identity`](../lean/TraceTilting/Diagonal.lean#L95) |
| Section 5. Resolvent inequality and equality test on all admissible rational inputs, expressed as matrix traces. | [`TraceBridge.rational_resolvent`](../lean/TraceTilting/Rational.lean#L20) |
