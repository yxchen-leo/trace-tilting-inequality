module

public import TraceTilting

/-!
# Solution for the paper

Complete proofs of the statements compared with the separate challenge.
See NOTICE for the external statements and contributions.
-/

@[expose] public section
noncomputable section
namespace TraceTiltingClaim

open Matrix
open scoped MatrixOrder Matrix.Norms.L2Operator ComplexOrder NNReal
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
local notation "Mat" => Matrix ι ι ℂ

theorem log_gap {a b M : ℝ} (hb : 0 < b) (hba : b < a) (haM : a ≤ M) :
    (a - b)^2 / (24 * M^3) < 1 / Real.sqrt (a*b) - (Real.log a - Real.log b)/(a-b) := by
  exact TraceGap.log_gap hb hba haM

theorem inequality {A B C : Mat} (hA : A.PosSemidef) (hB : B.PosSemidef) (hC : C.PosSemidef)
    (hAB : A + B = 1) {s : ℝ} (hs : 0 < s) (hs' : s < 1) :
    ((C * A * C) ^ (1 + s) * B).trace ≤ ((C * B * C) ^ s * (C * A * C)).trace := by
  exact MO431996.mo431996 hA hB hC hAB hs hs'

theorem equality {A B C : Mat} (hA : A.PosSemidef) (hB : B.PosSemidef) (hC : C.PosSemidef)
    (hAB : A + B = 1) {s : ℝ} (hs : 0 < s) (hs' : s < 1) :
    ((C * A * C) ^ (1 + s) * B).trace = ((C * B * C) ^ s * (C * A * C)).trace ↔
      (C * A * C) * (C * B * C) = 0 := by
  exact MO431996.mo431996_equality hA hB hC hAB hs hs'

end TraceTiltingClaim
end
