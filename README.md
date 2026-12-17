# Commutator remainders for the sharp trace tilting inequality

This research snapshot contains a Lean proof of Theorem 1.2 of the [companion paper](https://github.com/yxchen-leo/trace-tilting-inequality/blob/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88/output/pdf/TraceTilting.pdf) and an extension. It quantifies the deficit of the sharp trace comparison for positive semidefinite matrices by higher commutators and an additional nonnegative double integral. The equality criterion covers all ranks. The leading coefficient is optimal at every positive spectral cap in every positive dimension.

* [Mathematical statements, relation to earlier results and proof guide](lean/README.md)
* [Independent Challenge](lean/Challenge.lean) and [Solution](lean/Solution.lean)
* [Metadata and alignment](formalization.yaml) and [Comparator configuration](lean/comparator.json)

The baseline sharp inequality is due to [Cheng and Liu](https://arxiv.org/pdf/2610.39598#page=4), Proposition 5. The new selection concerns quantitative remainders. Priority for the refinements is unknown. The [version 1.0.0 repository](https://github.com/yxchen-leo/trace-tilting-inequality/tree/144d4a2b5ea07e8e7f1a936dc87bca7c936ffb88) preserves the earlier manuscript and proofs.

Chen Yanxi is the responsible author and maintainer. OpenAI Codex (GPT-6) was used extensively in research, formalization, verification and writing. The formalization uses Lean 4.35.0 with a pinned Mathlib dependency. See the [project README](lean/README.md) for the exact scope, limitations and build commands.

[Apache-2.0](LICENSE) · [Attribution](NOTICE)
