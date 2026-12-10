import Mathlib

open scoped BigOperators Matrix

noncomputable def cepollaroGapRoot (d : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (d : ℂ))

noncomputable def cepollaroGapTau (d : ℕ) : ℂ :=
  -Complex.exp ((Real.pi : ℂ) * Complex.I / (d : ℂ))

/-- Entries of the single-qudit displacement from Eq. (II.4). -/
noncomputable def cepollaroGapDisplacement (d : ℕ) (a : ZMod d × ZMod d) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  fun x y => cepollaroGapTau d ^ (a.1.val * a.2.val) *
    (if x.val = (y.val + a.1.val) % d then cepollaroGapRoot d ^ (a.2.val * y.val) else 0)

noncomputable def cepollaroGapProduct4 {P R : Type} (A : Fin 4 → Matrix P R ℂ) :
    Matrix (Fin 4 → P) (Fin 4 → R) ℂ :=
  fun x y => ∏ i : Fin 4, A i (x i) (y i)

noncomputable def cepollaroGapPower4 {P R : Type} (V : Matrix P R ℂ) :
    Matrix (Fin 4 → P) (Fin 4 → R) ℂ :=
  cepollaroGapProduct4 (fun _ => V)

noncomputable def cepollaroGapAlt {H : Type} (D : Matrix H H ℂ) :
    Matrix (Fin 4 → H) (Fin 4 → H) ℂ :=
  cepollaroGapProduct4 (![D, Dᴴ, D, Dᴴ] : Fin 4 → Matrix H H ℂ)

/-- The Weyl operator average in Eq. (III.4). -/
noncomputable def cepollaroGapQ (d : ℕ) [NeZero d] :
    Matrix (Fin 4 → ZMod d) (Fin 4 → ZMod d) ℂ :=
  ((d : ℂ) ^ 2)⁻¹ • (∑ a : ZMod d × ZMod d, cepollaroGapAlt (cepollaroGapDisplacement d a))

noncomputable def cepollaroGapPerm (H : Type) (σ : Equiv.Perm (Fin 4)) :
    Matrix (Fin 4 → H) (Fin 4 → H) ℂ := by
  classical
  exact Equiv.Perm.permMatrix ℂ (Equiv.arrowCongr σ.symm (Equiv.refl H))

/-- The normalized fourth moment in Eqs. (III.8) and (III.9). -/
noncomputable def cepollaroGapA4 (H : Type) [Fintype H] :
    Matrix (Fin 4 → H) (Fin 4 → H) ℂ :=
  (Nat.choose (Fintype.card H + 3) 4 : ℂ)⁻¹ •
    ((24 : ℂ)⁻¹ • (∑ σ : Equiv.Perm (Fin 4), cepollaroGapPerm H σ))

/-- The average extrinsic minus intrinsic linear stabilizer entropy in Eq. (III.7). -/
noncomputable def cepollaroGapASE {d : ℕ} [NeZero d] (V : Matrix (ZMod d) (Fin 3) ℂ) : ℂ :=
  3 * Matrix.trace (cepollaroGapQ 3 * cepollaroGapA4 (ZMod 3)) -
    (d : ℂ) * Matrix.trace
      (cepollaroGapQ d * cepollaroGapPower4 V * cepollaroGapA4 (Fin 3) * (cepollaroGapPower4 V)ᴴ)

/-- A qutrit admits a zero-gap isometric embedding into each single qudit of dimension 2^m, m ≥ 2. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ V : Matrix (ZMod (2 ^ m)) (Fin 3) ℂ,
    Vᴴ * V = 1 ∧ cepollaroGapASE V = 0
