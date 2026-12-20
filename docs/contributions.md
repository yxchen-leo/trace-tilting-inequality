# Sources and contributions

## Mathematical context

[Original question](https://mathoverflow.net/questions/431996/a-matrix-inequality) · [Earlier public record](https://github.com/lefttosolve2/open-math-agents/issues/292241) · [Predecessor sources](https://github.com/yxchen-leo/open-math-agents/tree/2d587124cbbe45ac7a3f588fcdef7306888d702f/research/mo-431996)

gondolf posed the question. Joseph Van Name proposed the sharper factor. Hao-Chung Cheng and Po-Chieh Liu proved that factor in Proposition 5 of Sharp Tilting Inequalities.

The original coefficient-one inequality follows from the sharper bound of Cheng and Liu. The present work supplies a direct resolvent proof, a formalization and a quantitative remainder. No priority claim is made for either coefficient.

[Cheng and Liu, Proposition 5, inequality (13)](https://arxiv.org/pdf/2610.39598#page=4) gives the sharp factor. Section 1 explains the substitution and compression to the range of the congruence matrix. The direct coefficient-one proof and its formalization are recorded in [issue 292241](https://github.com/lefttosolve2/open-math-agents/issues/292241). That issue requested a statement covering arbitrary positive semidefinite matrices.

## Development history

The earlier proof and subsequent work published under [yxchen-leo](https://github.com/yxchen-leo) provide the basis for this edition. The [request to correct the statement](https://github.com/lefttosolve2/open-math-agents/issues/292241) was opened on 14 December 2026 at 05:51:42 UTC. An issue, discussion or proof submission is a record of what was communicated. It does not by itself establish priority, acceptance or an assessment of novelty.

A separate scalar module proves the strict gap between the reciprocals of the geometric and logarithmic means. The paper combines it with a spectral cutoff argument. The exact tests cover resolvents and a noncommuting rank-one family.

The table identifies the earlier files used for the port. Checksums are for those inputs. Current files have separate entries in the [release inventory](../verification/SHA256SUMS).

| Standalone input | SHA-256 |
| --- | --- |
| [MO431996.lean](https://github.com/yxchen-leo/open-math-agents/blob/2d587124cbbe45ac7a3f588fcdef7306888d702f/research/mo-431996/MO431996.lean) | `120c1d47832bb91275f1d591a61f47c044a3c78df1c6f2bdbdbf1619f259d63f` |

The [upstream notice](../lean/UPSTREAM-NOTICE.txt) and [project notice](../NOTICE) explain the licenses and preserve contributor credits.

The diagonal target is due to [Genbox](https://github.com/lefttosolve2/open-math-agents/pull/82481). Its comparison in this edition uses the same scalar variables and hypotheses. For the distinction from the original general question see the [maintainer’s explanation](https://github.com/lefttosolve2/open-math-agents/issues/292241#issuecomment-7865665737).

The five modules under [Strong](../lean/TraceTilting/Strong/) are unchanged from the [separate proof of Theorem 1.2](https://github.com/yxchen-leo/trace-tilting-inequality/tree/f612a79e59f215e295ce0cbb3816320b5097c249). Their argument establishes additional stability terms. New proofs identify the resolvent and cutoff integrals in the notation of the manuscript, derive the original comparison from the sharper one, and verify the rank-one example and diagonal formulation.

## Authorship and computational assistance

The manuscript is attributed to Chen Yanxi. OpenAI Codex (GPT-6) was used extensively in the mathematical investigation, proof construction, Lean code, checking, literature searches, drafting and repository preparation. OpenAI Codex (`gpt-6.3-astra`) assisted with the additional comparisons, Lean proofs, manuscript revision and verification. Earlier contributors have their own roles and tool histories. The [bibliography](../paper/references.tex) gives the cited sources.

The [verification record](../verification/README.md) covers named formal statements and specific computations. Human assessment of the exposition and correspondence to the problem is a separate task. No external peer review or endorsement is implied.
