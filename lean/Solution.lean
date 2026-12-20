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

theorem resolvent {A B C : Mat} (ha : A.PosSemidef) (hb : B.PosSemidef)
    (hc : C.PosSemidef) (hab : A+B=1) {t : ℝ} (ht : 0 < t) :
    let X := C*A*C
    let Y := C*B*C
    let L := (X^2 * (t • (1 : Mat) + X)⁻¹ * B).trace.re
    let R := (X * Y * (t • (1 : Mat) + Y)⁻¹).trace.re
    L ≤ R ∧ (L = R → X * Y = 0) := by
  exact TraceBridge.resolvent ha hb hc hab ht

theorem weighted_integral {X P : Mat} (hx : X.PosDef) (hp : P.PosDef)
    {s : ℝ} (hs : 0 < s) (hs' : s < 1) :
    let K := X ^ (-(1:ℝ)/2) * P * X ^ (-(1:ℝ)/2)
    let Z := X ^ (s/2)
    let g := fun u : ℝ =>
      let R := (K + u • (1 : Mat))⁻¹
      u^s * (Z * R * Z * R).trace.re
    let β := ∫ u in Ioi (0:ℝ), u^(s-1)/(u+1)
    0 < β ∧ IntegrableOn g (Ioi 0) ∧
      s * (X * P^(s-1)).trace.re ≤ β⁻¹ * ∫ u in Ioi (0:ℝ), g u := by
  exact TraceBridge.weighted_integral hx hp hs hs'

theorem matrix_example (p q : ℝ) (hp : 0 < p) (hq : 0 ≤ q) (hle : q ≤ p) :
    let A : Matrix (Fin 2) (Fin 2) ℂ := !![1,0;0,0]
    let B := 1 - A
    let C := !![(p:ℂ),(q:ℂ);q,p]
    let X := C * A * C
    let Y := C * B * C
    let r := p^2 + q^2
    let d := 2*p*q
    let D := X * Y - Y * X
    A.PosSemidef ∧ B.PosSemidef ∧ C.PosSemidef ∧
    ‖X + Y‖ = r + d ∧
    (X * B).trace = (q:ℂ)^2 ∧ (X * Y).trace = (d:ℂ)^2 ∧
    (Dᴴ * D).trace.re = 2*d^2*(r^2-d^2) ∧
    (∀ z : ℝ, 0 < z → X^z = r^(z-1) • X ∧ Y^z = r^(z-1) • Y) ∧
    (X * Y = 0 ↔ q = 0) ∧ (X = Y ↔ q = p) ∧
    X = vecMulVec (fun i => C i 0) (star (fun i => C i 0)) ∧
    Y = vecMulVec (fun i => C i 1) (star (fun i => C i 1)) ∧
    (0 < q → q < p → 0 < (Dᴴ * D).trace.re) := by
  exact TraceExamples.matrix_example p q hp hq hle

theorem matrix_reduction (p q : ℝ) (hp : 0 < p) (hq : 0 ≤ q) (hle : q ≤ p) :
    let A : Matrix (Fin 2) (Fin 2) ℂ := !![1,0;0,0]
    let B := 1 - A
    let C := !![(p:ℂ),(q:ℂ);q,p]
    let X := C * A * C
    let Y := C * B * C
    let s := (1:ℝ)/2
    let W := X^(1+s/2)
    let D := W * Y - Y * W
    let r := p^2 + q^2
    let d := 2*p*q
    let M := r + d
    Real.sqrt r * ((X^(1+s)*B).trace.re + (Dᴴ * D).trace.re / (24*M^3)) =
        r*q^2 + r*d^2*(r^2-d^2)/(12*M^3) ∧
    Real.sqrt r * ((s^s * (1-s)^(1-s)) * (X * Y^s).trace.re) = d^2/2 := by
  exact TraceExamples.matrix_reduction p q hp hq hle

theorem rank_one (p q : ℝ) (hp : 0 < p) (hq : 0 ≤ q) (hle : q ≤ p) :
    let r := p^2 + q^2
    let d := 2*p*q
    let M := r + d
    let lhs := r*q^2 + r*d^2*(r^2-d^2)/(12*M^3)
    lhs ≤ d^2/2 ∧ (lhs = d^2/2 ↔ q = 0 ∨ q = p) := by
  exact TraceExamples.rank_one p q hp hq hle

theorem diagonal (m : ℕ) (a b c : Fin m → ℝ) (s : ℝ)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (hc : ∀ i, 0 ≤ c i)
    (hab : ∀ i, a i + b i = 1) (hs : 0 < s) (hs' : s < 1) :
    ∑ i, (c i * a i * c i) ^ (1 + s) * b i ≤
      ∑ i, (c i * b i * c i) ^ s * (c i * a i * c i) := by
  exact TraceExamples.diagonal m a b c s ha hb hc hab hs hs'

end TraceTiltingClaim
end
