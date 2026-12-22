# Verification record

Version 1.2.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 25 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 106 declarations. None uses an axiom outside `propext`, `Quot.sound`, `Classical.choice`. 2 of these reports list no axioms |
| Independent comparison | `Lake.Check` matched the 28 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Exact examples](computations.log) | The recorded output agrees with the new run |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 9 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 28 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The release attachment `paper-source.zip` contains the TeX sources of the article. Its SHA-256 is `dc88282f81e79a5511ded9ec325f9c012ac6aedcfb2017335573e12fa9a039f7`.

Running `python scripts/package_arxiv.py --test` creates the separate combined manuscript and software archive. The resulting `TraceTilting-arXiv.zip` has 50 files. Its SHA-256 is `bbb98117928fc29f6f8f3de77b76d848af4ebe9f212f7418c100b8d420992f45`.
