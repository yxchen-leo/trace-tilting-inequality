# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- [Challenge.lean](Challenge.lean) imports Mathlib only and states 12 questions. Each deliberate `sorry` marks one proof obligation.
- [Solution.lean](Solution.lean) imports [TraceTilting.lean](TraceTilting.lean) and proves the same 12 statements using the development. It never imports the challenge.
- [comparator.json](comparator.json) names the 12 statements. It leaves no definition open for replacement. [audit.json](audit.json) adds 33 theorems and lists all 17 modules in build order.

The question and answer intentionally have matching names in separate environments. Import `TraceTilting` to use the library or `Solution` to use the paper-facing declarations. Importing both question and answer in one environment would duplicate the declarations.

## Check locally

Run `lake exe cache get` and `lake build` here. The question module produces 12 expected placeholder warnings. From the repository root run `python scripts/check_lean.py` to reconstruct the modules in fresh storage, compare the theorem statements and replay the exported dependencies. See the [reproduction guide](../docs/reproducibility.md) for the trust assumptions and the optional Linux command.

## How the arguments fit together

The files ending in [Equality.lean](TraceTilting/Equality.lean) give the direct proof for arbitrary matrices. [LogGap.lean](TraceTilting/LogGap.lean) proves the scalar bound separately. [Strong](TraceTilting/Strong/) gives the sharp matrix estimate and the [additional terms](../docs/stability.md). The two directories use different namespaces.

[Bridge.lean](TraceTilting/Bridge.lean) proves Proposition 2.1 in the order in the paper and derives the original comparison from the sharp bound. [Weighted.lean](TraceTilting/Weighted.lean) states Lemma 3.1 with its actual integral. [Rank.lean](TraceTilting/Rank.lean) derives the reduction for the rank-one family. [Examples.lean](TraceTilting/Examples.lean) proves the resulting scalar inequality and the separate diagonal formulation.

## Module order

| Module | Direct imports |
| --- | --- |
| [TraceTilting.QuadraticForms](TraceTilting/QuadraticForms.lean) | `Mathlib` |
| [TraceTilting.Resolvent](TraceTilting/Resolvent.lean) | `TraceTilting.QuadraticForms` |
| [TraceTilting.FractionalPowers](TraceTilting/FractionalPowers.lean) | `TraceTilting.Resolvent` |
| [TraceTilting.Equality](TraceTilting/Equality.lean) | `TraceTilting.FractionalPowers` |
| [TraceTilting.LogGap](TraceTilting/LogGap.lean) | `Mathlib` |
| [TraceTilting.Strong.Cutoff](TraceTilting/Strong/Cutoff.lean) | Mathlib imports listed in [audit.json](audit.json) |
| [TraceTilting.Strong.Moment](TraceTilting/Strong/Moment.lean) | `TraceTilting.Strong.Cutoff` |
| [TraceTilting.Strong.Hierarchy](TraceTilting/Strong/Hierarchy.lean) | `TraceTilting.Strong.Moment` |
| [TraceTilting.Strong.Energy](TraceTilting/Strong/Energy.lean) | `TraceTilting.Strong.Hierarchy` |
| [TraceTilting.Strong.Equality](TraceTilting/Strong/Equality.lean) | `TraceTilting.Strong.Energy` |
| [TraceTilting.Bridge](TraceTilting/Bridge.lean) | `TraceTilting.Equality`, `TraceTilting.Strong.Equality` |
| [TraceTilting.Examples](TraceTilting/Examples.lean) | `Mathlib` |
| [TraceTilting.Weighted](TraceTilting/Weighted.lean) | `TraceTilting.Strong.Equality` |
| [TraceTilting.Rank](TraceTilting/Rank.lean) | `TraceTilting.Strong.Equality`, `Mathlib.Tactic.FinCases` |
| [TraceTilting](TraceTilting.lean) | `TraceTilting.Equality`, `TraceTilting.LogGap`, `TraceTilting.Bridge`, `TraceTilting.Examples`, `TraceTilting.Weighted`, `TraceTilting.Rank` |
| [Solution](Solution.lean) | `TraceTilting` |
| [Challenge](Challenge.lean) | `Mathlib` |
