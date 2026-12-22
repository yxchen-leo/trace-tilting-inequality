# Exact computations

The first test enumerates real symmetric matrices with denominator four, positive semidefinite complements and a grid of positive semidefinite congruences. It checks the pointwise resolvent inequality and its equality condition at three positive parameters.

The second test checks the half-power case of the commutator bound on the rank-one family of Section 5. Multiplication by the square root of the common nonzero eigenvalue leaves only rational operations. For the two exact counts, see [the kernel computation](../lean/TraceTilting/FiniteTables.lean). The [rational matrix proof](../lean/TraceTilting/Rational.lean) takes the original bounds on all six entries as hypotheses. The [rank-one proof](../lean/TraceTilting/Rank.lean) treats every real parameter in the stated ranges. The Python computations also evaluate the norm formula directly.

From the repository root, use a regular Python interpreter with assertions enabled.

```sh
python -B scripts/check_computations.py
```

The script runs `finite.py` from this directory and compares its entire output with `expected.txt`.
