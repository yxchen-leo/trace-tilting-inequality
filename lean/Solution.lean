module

public import TraceTilting

/-!
# Stability of the sharp trace tilting inequality

All matrices act on a finite-dimensional complex Hilbert space. The matrix norm is
the Euclidean operator norm. Traces in inequalities are written using their real
parts. The first theorem records the two reality facts as well.

The coefficient and the inequality without the remainder are due to Cheng and
Liu, Proposition 5 of arXiv:2610.39598. The one-commutator estimate is Theorem
1.2 of the companion manuscript. The second result retains additional terms
from the logarithmic mean and from the cutoff proof of the power estimate.
See the project README for the derivation and the relation to those sources.
-/

@[expose] public section
noncomputable section
namespace TraceTiltingClaim

open Matrix MeasureTheory Set
open scoped MatrixOrder Matrix.Norms.L2Operator ComplexOrder
open TraceStrong
variable {n : Type*} [Fintype n] [DecidableEq n]
local notation "Mat" => Matrix n n ℂ

/-- The one-commutator inequality. The equality criterion applies both to this
bound and to the sharp comparison obtained by discarding the commutator. -/
theorem commutator_bound {A B C : Mat} (ha : A.PosSemidef) (hb : B.PosSemidef)
    (hc : C.PosSemidef) (hab : A + B = 1) {s M : ℝ} (hs : 0 < s) (hs' : s < 1)
    (hm : 0 < M) (hM : ‖C * C‖ ≤ M) :
    let X := C * A * C
    let Y := C * B * C
    let W := X ^ (1 + s/2)
    let D := W * Y - Y * W
    let L := (X ^ (1 + s) * B).trace
    let T := (X * Y ^ s).trace
    let R := (s^s * (1-s)^(1-s)) * T.re
    let H := (Dᴴ * D).trace.re / (24 * M^3)
    let E := X * Y = Y * X ∧ ∀ v : n → ℂ, v ≠ 0 → ∀ x y : ℝ,
      X *ᵥ v = x • v → Y *ᵥ v = y • v → x*y = 0 ∨ s*y = (1-s)*x
    L.im = 0 ∧ T.im = 0 ∧ L.re + H ≤ R ∧ (L.re + H = R ↔ E) ∧ (L.re = R ↔ E) := by
  exact ⟨trace_im (pow_ps _ _) hb, trace_im (sandwich_ps hc ha) (pow_ps _ _),
    theorem12 ha hb hc hab ⟨hs,hs'⟩ hm hM⟩

/-- Any finite number of iterated commutators can be retained together
with a second nonnegative integral involving a sandwiched resolvent
commutator. The integral is finite even for singular inputs.
The iteration is repeated application of the map Z ↦ ZS - SZ. -/
theorem stability {A B C : Mat} (ha : A.PosSemidef) (hb : B.PosSemidef)
    (hc : C.PosSemidef) (hab : A + B = 1) {s M : ℝ} (hs : 0 < s) (hs' : s < 1)
    (hm : 0 < M) (hM : ‖C * C‖ ≤ M) (N : ℕ) :
    let X := C * A * C
    let Y := C * B * C
    let S := X + Y
    let W := X ^ (1 + s/2)
    let U := X ^ ((1 + s/2)/2)
    let κ := s^s * (1-s)^(1-s)
    let β := ∫ t in Ioi (0 : ℝ), t^(s-1)/(t+1)
    let μ := ((volume : Measure ℝ).restrict (Ioi 0)).prod (volume.restrict (Ioi (0 : ℝ)))
    let g := fun p : ℝ × ℝ =>
      let R := (Y + p.2 • (1 : Mat) + p.1 • X)⁻¹
      let D := U * (X * R - R * X) * U
      p.1^s * (Dᴴ * D).trace.re
    let H := ∑ k ∈ Finset.range N,
      let D := (fun Z : Mat => Z * S - S * Z)^[k+1] W
      ((2*k+1 : ℝ)/(2*k+3))/(2*M)^(2*k+3) * (Dᴴ * D).trace.re
    let L := (X ^ (1 + s) * B).trace.re + H +
      (κ * (s*(s+2)/(8*M^2)) / β) * (∫ p, g p ∂μ)
    let T := κ * (X * Y ^ s).trace.re
    0 < β ∧ IntegrableOn (fun t : ℝ => t^(s-1)/(t+1)) (Ioi 0) ∧
    Integrable g μ ∧ (0 ≤ᵐ[μ] g) ∧ L ≤ T ∧
    (L = T ↔ X * Y = Y * X ∧ ∀ v : n → ℂ, v ≠ 0 → ∀ x y : ℝ,
      X *ᵥ v = x • v → Y *ᵥ v = y • v → x*y = 0 ∨ s*y = (1-s)*x) := by
  have h : s ∈ Ioo (0:ℝ) 1 := ⟨hs,hs'⟩
  have hp := tilt_stable ha hb hc hab h hm hM N
  have he := stable_equality ha hb hc hab h hm hM N
  dsimp only
  simp only [iterate_eq, sum_xy hab, (beta_eq h).2]
  exact ⟨beta_pos h, (beta_eq h).1, hp.1, density_nn _ _ _, hp.2, he⟩

/-- At each prescribed positive cap in every positive dimension,
any smaller leading constant fails even without the remainders. -/
theorem optimal_coefficient [Nonempty n] {s M K : ℝ} (hs : 0 < s) (hs' : s < 1)
    (hm : 0 < M) (hk : K < s^s * (1-s)^(1-s)) :
    ∃ A B C : Mat, A.PosSemidef ∧ B.PosSemidef ∧ C.PosSemidef ∧ A + B = 1 ∧
      ‖C * C‖ ≤ M ∧ K * (C * A * C * (C * B * C)^s).trace.re <
        ((C * A * C)^(1+s) * B).trace.re := by
  exact optimal ⟨hs,hs'⟩ hm hk

end TraceTiltingClaim
end
