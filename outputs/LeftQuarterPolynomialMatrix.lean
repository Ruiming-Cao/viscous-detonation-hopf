import LeftQuarterTaylor

noncomputable section
namespace HopfSpec.LeftArc

/-- Matrix Taylor terms evaluated at a spatial increment of one quarter. -/
def quarterTerm : ℕ → Matrix (Fin 4) (Fin 4) ℝ
  | 0 => 1
  | n+1 => (4*((n:ℝ)+1))⁻¹ • (burntJacobian leftParam * quarterTerm n)

def quarterSum : ℕ → Matrix (Fin 4) (Fin 4) ℝ
  | 0 => quarterTerm 0
  | n+1 => quarterSum n + quarterTerm (n+1)

theorem quarterTerm_apply (n : ℕ) (v : ProfilePoint) :
    (quarterTerm n).mulVec v = (1/4:ℝ)^n • baseTaylorCoeff n v := by
  induction n with
  | zero => simp [quarterTerm,baseTaylorCoeff]
  | succ n ih =>
    rw [quarterTerm,Matrix.smul_mulVec_assoc,←Matrix.mulVec_mulVec,ih,
      Matrix.mulVec_smul,←burntJacobian_derivative]
    change (4*((n:ℝ)+1))⁻¹ • ((1/4:ℝ)^n • baseMatrix (baseTaylorCoeff n v)) =
      (1/4:ℝ)^(n+1) • (((n:ℝ)+1)⁻¹ • baseMatrix (baseTaylorCoeff n v))
    rw [smul_smul,smul_smul,mul_inv_rev,pow_succ]
    congr 1
    ring

theorem quarterSum_apply (n : ℕ) (v : ProfilePoint) :
    (quarterSum n).mulVec v = baseTaylor n (1/4) v := by
  induction n with
  | zero => simp [quarterSum,quarterTerm,baseTaylor]
  | succ n ih =>
    rw [quarterSum,Matrix.add_mulVec,ih,quarterTerm_apply]
    rfl

#print axioms quarterTerm_apply
#print axioms quarterSum_apply
end HopfSpec.LeftArc
