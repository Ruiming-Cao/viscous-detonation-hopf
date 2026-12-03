import Round2wShifted

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow

/-- Two exact state curves, with the same initial tangent. The two growth factors
come separately from the state difference and the tangent along the second state. -/
theorem two_flow_tangent {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : E → E} {A : E → E →L[ℝ] E} {X Y U V : ℝ → E} {S : Set E} {T K μ H : ℝ}
    (hm : 0≤μ) (hh : 0≤H)
    (sx : solvesOn (fun _ => F) X 0 T) (sy : solvesOn (fun _ => F) Y 0 T)
    (su : solvesOn (fun t => A (X t)) U 0 T) (sv : solvesOn (fun t => A (Y t)) V 0 T)
    (ux : MapsTo X (Icc 0 T) S) (uy : MapsTo Y (Icc 0 T) S) (ini : U 0=V 0)
    (drift : ∀ x∈S, ∀ y∈S, ‖F x-F y+K • (x-y)‖≤(K+μ)*‖x-y‖)
    (jac : ∀ x∈S, ∀ w, ‖A x w+K • w‖≤(K+μ)*‖w‖)
    (diff : ∀ x∈S, ∀ y∈S, ∀ w, ‖A x w-A y w‖≤H*‖x-y‖*‖w‖)
    {t : ℝ} (ht : t∈Icc 0 T) :
    ‖U t-V t‖≤Real.exp (2*μ*t)*(t*(H*‖X 0-Y 0‖*‖V 0‖)) := by
  have states (s : ℝ) (hs : s∈Icc 0 T) :
      ‖X s-Y s‖≤Real.exp (μ*s)*‖X 0-Y 0‖ := by
    have r:=shifted_growth (d:=fun r => X r-Y r) (K:=K) (μ:=μ) (ε:=0)
      (fun r hr => (sx r hr).sub (sy r hr)) (le_refl _)
      (fun r hr => by simpa only [mul_zero,add_zero] using
        (drift (X r) (ux (Ico_subset_Icc_self hr)) (Y r) (uy (Ico_subset_Icc_self hr)))) hs
    simpa only [mul_zero,add_zero] using r
  have tangent (s : ℝ) (hs : s∈Icc 0 T) : ‖V s‖≤Real.exp (μ*s)*‖V 0‖ := by
    have r:=shifted_growth (K:=K) (μ:=μ) (ε:=0) sv (le_refl _)
      (fun r hr => by simpa only [mul_zero,add_zero] using
        (jac (Y r) (uy (Ico_subset_Icc_self hr)) (V r))) hs
    simpa only [mul_zero,add_zero] using r
  have b (s : ℝ) (hs : s∈Ico 0 T) :
      ‖(A (X s) (U s)-A (Y s) (V s))+K • (U s-V s)‖ ≤
        (K+2*μ)*‖U s-V s‖+Real.exp (2*μ*s)*(H*‖X 0-Y 0‖*‖V 0‖) := by
    have st:=Ico_subset_Icc_self hs
    have dec : (A (X s) (U s)-A (Y s) (V s))+K • (U s-V s)=
        (A (X s) (U s-V s)+K • (U s-V s))+(A (X s) (V s)-A (Y s) (V s)) := by
      rw [map_sub]; abel
    rw [dec]
    apply (norm_add_le ..).trans
    apply add_le_add
    · exact (jac (X s) (ux st) _).trans (mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _))
    · apply (diff (X s) (ux st) (Y s) (uy st) _).trans
      have m:=mul_le_mul (mul_le_mul_of_nonneg_left (states s st) hh)
        (tangent s st) (norm_nonneg _) (mul_nonneg hh (mul_nonneg (Real.exp_pos _).le (norm_nonneg _)))
      apply m.trans_eq
      rw [show 2*μ*s=μ*s+μ*s by ring,Real.exp_add]
      ring
  have r:=shifted_growth (K:=K) (μ:=2*μ) (δ:=0)
    (d:=fun s => U s-V s) (fun s hs => (su s hs).sub (sv s hs))
    (show ‖U 0-V 0‖≤0 by rw [ini,sub_self,norm_zero]) b ht
  simpa only [zero_add] using r

#print axioms two_flow_tangent
end HopfSpec.VolumeFlow
