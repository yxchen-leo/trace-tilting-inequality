# Verification record

Version 1.0.0 (manuscript) · Repository v1.0.1 · [Manifest and environment](manifest.json) · [SHA-256 inventory](SHA256SUMS)

The 18 December 2026 layout update preserves the manuscript version. The [paper log](paper.log) covers the new PDF and source archive. The Lean log covers the unchanged proof sources.

| Check | Recorded result |
| --- | --- |
| [Lean reconstruction](lean.log) | 8 project modules built from source with the pinned dependencies |
| Axiom audit | 20 declarations using only `Classical.choice`, `Quot.sound` and `propext` |
| Independent interface | 3 statements and their referenced definitions matched in `Lake.Check` |
| Kernel | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Exact examples](computations.log) | All recorded values reproduced |
| [Manuscript](paper.log) | Tectonic built the paper and its extracted archive. pdfLaTeX also compiled the archive. |
| [Margins](../scripts/check_pdf.py) | All 8 pages passed the one-inch check, including running heads and page numbers. |

The 3 `sorry` placeholders belong exclusively to the deliberately separate challenge module. The proof modules contain none. The recorded comparison used the public Lake libraries on Windows. The optional Linux command has its own CI output.

Exact arithmetic verifies 5,940 resolvent comparisons and 3,320 tests of the half-power rank-one formula. The scalar gap is proved independently in Lean. The limits of the formalization are documented in the [theorem map](../docs/theorem-map.md). The logs describe local checks. No priority determination or external mathematical review is implied.

Run `python scripts/verify_release.py` to verify the checkout. The manifest covers the material and logs. The checksum list additionally covers the manifest and excludes itself. A digest confirms consistency with this version. The [reproduction guide](../docs/reproducibility.md) explains how to rerun the checks.

The GitHub release attaches a TeX-only `paper-source.zip` for the manuscript. The larger bundle below also contains Lean and Python files, so its digest is different.

The deterministic source bundle `TraceTilting-arXiv.zip` has 33 entries. Recreate it with `python scripts/package_arxiv.py --test`. Its SHA-256 digest is

```text
fece58b243f5446be65b3c770a707ce96b2880d5c784b04ad9e179137a903183
```
