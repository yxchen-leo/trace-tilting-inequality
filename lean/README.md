# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- [Challenge.lean](Challenge.lean) imports Mathlib only and states 28 questions. Each deliberate `sorry` marks one proof obligation.
- [Solution.lean](Solution.lean) imports [TraceTilting.lean](TraceTilting.lean) and proves the same 28 statements using the development. It never imports the challenge.
- [comparator.json](comparator.json) names the 28 statements. It leaves no definition open for replacement. [audit.json](audit.json) adds 78 theorems and lists all 25 modules in build order.

The question and answer intentionally have matching names in separate environments. Import `TraceTilting` to use the library or `Solution` to use the paper-facing declarations. Importing both question and answer in one environment would duplicate the declarations.

## Check locally

Run `lake exe cache get` and `lake build` here. The question module produces 28 expected placeholder warnings. From the repository root run `python scripts/check_lean.py` to reconstruct the modules in fresh storage, compare the theorem statements and replay the exported dependencies. See the [reproduction guide](../docs/reproducibility.md) for the trust assumptions and the optional Linux command.

## How the arguments fit together

The files ending in [Equality.lean](TraceTilting/Equality.lean) give the direct proof for arbitrary matrices. [LogGap.lean](TraceTilting/LogGap.lean) proves the scalar bound separately. [Strong](TraceTilting/Strong/) gives the sharp matrix estimate and the [additional terms](../docs/stability.md). The two directories use different namespaces.

[Bridge.lean](TraceTilting/Bridge.lean) proves Proposition 2.1 in the order in the paper and derives the original comparison from the sharp bound. [Weighted.lean](TraceTilting/Weighted.lean) states Lemma 3.1 with its actual integral. [Rank.lean](TraceTilting/Rank.lean) derives the reduction for the rank-one family. [Examples.lean](TraceTilting/Examples.lean) proves the resulting scalar inequality and the separate diagonal formulation.

## Where to find the formulas

[Diagonal](TraceTilting/Diagonal.lean) gives the trace before rearrangement, the exact sum of squares and the spectral commutator. [Spectral](TraceTilting/Spectral.lean) treats the two matrix integrals, the resolvent inequalities, the logarithmic mean and strictness. [Differentiation](TraceTilting/Differentiation.lean) proves the derivative by two integral bounds. [IntegratedRow](TraceTilting/IntegratedRow.lean) integrates the lower bound column by column. [Mixture](TraceTilting/Mixture.lean) returns to the printed parameter by inversion.

[FiniteTables](TraceTilting/FiniteTables.lean) computes both finite populations and counts in the kernel. [FiniteChecks](TraceTilting/FiniteChecks.lean) relates the integer tests to rational matrix arithmetic. [Rational](TraceTilting/Rational.lean) states the comparison using the bounds on the entries alone.

## Module order

| Module | Direct imports |
| --- | --- |
| [TraceTilting.QuadraticForms](TraceTilting/QuadraticForms.lean) | `Mathlib` |
| [TraceTilting.Resolvent](TraceTilting/Resolvent.lean) | `TraceTilting.QuadraticForms` |
| [TraceTilting.FractionalPowers](TraceTilting/FractionalPowers.lean) | `TraceTilting.Resolvent` |
| [TraceTilting.Equality](TraceTilting/Equality.lean) | `TraceTilting.FractionalPowers` |
| [TraceTilting.LogGap](TraceTilting/LogGap.lean) | `Mathlib` |
| [TraceTilting.Strong.Cutoff](TraceTilting/Strong/Cutoff.lean) | `Mathlib.Analysis.Matrix.Order`, `Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Order`, `Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.IntegralRepresentation`, `Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Isometric`, `Mathlib.Analysis.SpecialFunctions.Integrals.Basic`, `Mathlib.Analysis.SpecialFunctions.Integrals.Log`, `Mathlib.MeasureTheory.Integral.Prod`, `Mathlib.MeasureTheory.Integral.IntegralEqImproper`, `Mathlib.Analysis.SpecialFunctions.Pow.Deriv`, `Mathlib.Analysis.Calculus.Deriv.Inv`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.GCongr`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.FunProp`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.ByContra` |
| [TraceTilting.Strong.Moment](TraceTilting/Strong/Moment.lean) | `TraceTilting.Strong.Cutoff` |
| [TraceTilting.Strong.Hierarchy](TraceTilting/Strong/Hierarchy.lean) | `TraceTilting.Strong.Moment` |
| [TraceTilting.Strong.Energy](TraceTilting/Strong/Energy.lean) | `TraceTilting.Strong.Hierarchy` |
| [TraceTilting.Strong.Equality](TraceTilting/Strong/Equality.lean) | `TraceTilting.Strong.Energy` |
| [TraceTilting.Bridge](TraceTilting/Bridge.lean) | `TraceTilting.Equality`, `TraceTilting.Strong.Equality` |
| [TraceTilting.Examples](TraceTilting/Examples.lean) | `Mathlib` |
| [TraceTilting.Weighted](TraceTilting/Weighted.lean) | `TraceTilting.Strong.Equality` |
| [TraceTilting.Rank](TraceTilting/Rank.lean) | `TraceTilting.Strong.Equality`, `Mathlib.Tactic.FinCases` |
| [TraceTilting.FiniteTables](TraceTilting/FiniteTables.lean) | Lean prelude |
| [TraceTilting.FiniteChecks](TraceTilting/FiniteChecks.lean) | `TraceTilting.FiniteTables`, `Mathlib.LinearAlgebra.Matrix.NonsingularInverse`, `Mathlib.LinearAlgebra.Matrix.Trace`, `Mathlib.LinearAlgebra.Matrix.Notation`, `Mathlib.Tactic.FinCases`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Linarith` |
| [TraceTilting.Spectral](TraceTilting/Spectral.lean) | `TraceTilting.Weighted`, `TraceTilting.LogGap` |
| [TraceTilting.Differentiation](TraceTilting/Differentiation.lean) | `TraceTilting.Weighted` |
| [TraceTilting.IntegratedRow](TraceTilting/IntegratedRow.lean) | `TraceTilting.Weighted` |
| [TraceTilting.Mixture](TraceTilting/Mixture.lean) | `TraceTilting.Weighted` |
| [TraceTilting.Diagonal](TraceTilting/Diagonal.lean) | `TraceTilting.Bridge` |
| [TraceTilting.Rational](TraceTilting/Rational.lean) | `TraceTilting.FiniteChecks` |
| [TraceTilting](TraceTilting.lean) | `TraceTilting.Equality`, `TraceTilting.LogGap`, `TraceTilting.Bridge`, `TraceTilting.Examples`, `TraceTilting.Weighted`, `TraceTilting.Rank`, `TraceTilting.Spectral`, `TraceTilting.Differentiation`, `TraceTilting.IntegratedRow`, `TraceTilting.Mixture`, `TraceTilting.Diagonal`, `TraceTilting.Rational` |
| [Solution](Solution.lean) | `TraceTilting` |
| [Challenge](Challenge.lean) | `Mathlib` |
