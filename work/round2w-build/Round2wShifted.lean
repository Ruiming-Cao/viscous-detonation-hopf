import Round2vDissipation

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow

/-- Factoring out exponential growth allows errors with the same time envelope. -/
theorem shifted_growth {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {d d' : ℝ → E} {T K μ ε δ : ℝ}
    (hd : ∀ t∈Icc 0 T, HasDerivWithinAt d (d' t) (Icc 0 T) t)
    (start : ‖d 0‖≤δ)
    (ineq : ∀ t∈Ico 0 T, ‖d' t+K • d t‖≤(K+μ)*‖d t‖+Real.exp (μ*t)*ε)
    {t : ℝ} (ht : t∈Icc 0 T) :
    ‖d t‖≤Real.exp (μ*t)*(δ+t*ε) := by
  let g (s : ℝ) := Real.exp (-μ*s)
  have dg (s : ℝ) : HasDerivAt g (g s*(-μ)) s := by
    simpa [g] using ((hasDerivAt_id s).const_mul (-μ)).exp
  have gp (s : ℝ) : 0<g s := Real.exp_pos _
  have cancel (s : ℝ) : g s*Real.exp (μ*s)=1 := by
    dsimp only [g]
    rw [←Real.exp_add,show -μ*s+μ*s=0 by ring,Real.exp_zero]
  let y (s : ℝ) := g s • d s
  let dy (s : ℝ) := g s • d' s + (g s * (-μ)) • d s
  have der (s : ℝ) (hs : s∈Icc 0 T) : HasDerivWithinAt y (dy s) (Icc 0 T) s :=
    (dg s).hasDerivWithinAt.smul (hd s hs)
  have yn (s : ℝ) : ‖y s‖=g s*‖d s‖ := by simp [y,norm_smul,Real.norm_eq_abs,abs_of_pos (gp s)]
  have h (s : ℝ) (hs : s∈Ico 0 T) :
      ‖dy s+(K+μ) • y s‖≤(K+μ)*‖y s‖+ε := by
    have eq : dy s+(K+μ) • y s=g s • (d' s+K • d s) := by
      simp only [dy,y,smul_add,smul_smul,add_assoc]
      rw [←add_smul,show g s * -μ + (K+μ)*g s = g s*K by ring]
    rw [eq,norm_smul,Real.norm_eq_abs,abs_of_pos (gp s),yn]
    calc _ ≤ g s*((K+μ)*‖d s‖+Real.exp (μ*s)*ε) :=
           mul_le_mul_of_nonneg_left (ineq s hs) (gp s).le
         _ = _ := by rw [mul_add,←mul_assoc (g s) (Real.exp _),cancel,one_mul]; ring
  have r:=shifted_error_bound der (show ‖y 0‖≤δ by simpa [yn,g] using start) h ht
  rw [yn,sub_zero] at r
  have p:=mul_le_mul_of_nonneg_left r (Real.exp_pos (μ*t)).le
  rwa [←mul_assoc,mul_comm (Real.exp _) (g t),cancel,one_mul] at p

#print axioms shifted_growth
end HopfSpec.VolumeFlow
