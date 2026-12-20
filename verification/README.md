# Verification record

Version 1.1.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 17 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 45 declarations, each using only `Classical.choice`, `Quot.sound` and `propext` |
| Independent comparison | `Lake.Check` matched the 12 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Exact examples](computations.log) | The recorded output agrees with the new run |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 9 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 12 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The release attachment `paper-source.zip` contains the TeX sources for the article. Its digest is `23c150d5b9dfd8efdfa0130d21246ad015be292560c4c13102dd9510c005662d`.

Running `python scripts/package_arxiv.py --test` also includes the Lean library, exact computations and verification scripts. The resulting `TraceTilting-arXiv.zip` has 42 files. Its SHA-256 is `af88a11489d5bc43c49acedec3f2cdc6d7452863f25127e2375584c141e3b78d`.
