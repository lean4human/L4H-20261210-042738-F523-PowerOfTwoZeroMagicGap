-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Magic.CepollaroPowerOfTwoZeroMagicGap

open scoped BigOperators Matrix
open D5.S3.Quantum.Magic.CepollaroPowerOfTwoZeroMagicGap

private theorem cepollaroGapRoot_eq (d : ℕ) :
    cepollaroGapRoot d = D5.S3.Observer.WindowRegister.windowRoot d := by
  unfold cepollaroGapRoot D5.S3.Observer.WindowRegister.windowRoot
  congr 1 <;> push_cast <;> ring

private theorem cepollaroGapDisplacement_eq (d : ℕ) [NeZero d] (a : ZMod d × ZMod d) :
    cepollaroGapDisplacement d a = paperDisplacement d a := by
  ext x y
  simp only [cepollaroGapDisplacement, paperDisplacement, Matrix.smul_apply, smul_eq_mul,
    cepollaroGapRoot_eq, cepollaroGapTau, tau, displacement_entry]

private theorem cepollaroGapAlt_eq {H : Type} (A : Matrix H H ℂ) :
    cepollaroGapAlt A = alt A := by
  rfl

private theorem cepollaroGapPower4_eq {P R : Type} (V : Matrix P R ℂ) :
    cepollaroGapPower4 V = power4 V := by
  rfl

private theorem cepollaroGapQ_eq (d : ℕ) [NeZero d] :
    cepollaroGapQ d = Q d := by
  simp only [cepollaroGapQ, Q, cepollaroGapAlt_eq, cepollaroGapDisplacement_eq]

private theorem cepollaroGapA4_eq (H : Type) [Fintype H] :
    cepollaroGapA4 H = A4 H := by
  rfl

private theorem cepollaroGapASE_eq {d : ℕ} [NeZero d] (V : Matrix (ZMod d) (Fin 3) ℂ) :
    cepollaroGapASE V = aseGap V := by
  simp only [cepollaroGapASE, aseGap, score, cepollaroGapQ_eq, cepollaroGapPower4_eq,
    cepollaroGapA4_eq]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, cepollaroGapASE_eq] using
    D5.S3.Quantum.Magic.CepollaroPowerOfTwoZeroMagicGap.result
