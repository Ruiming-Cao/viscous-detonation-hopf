import Round2qFlowBox

noncomputable section
open Set
namespace HopfSpec.IgnitionFit
open private HopfSpec.VolumeFlow.barrier from Round2qFlowBox

private theorem upper_bound {H ε η : ℝ} (time : 0≤H) (herr : 0≤ε) (heta : 0≤η)
    {u d k : ℝ→ℝ} (du : ∀ s∈Icc 0 H, HasDerivWithinAt u (d s) (Icc 0 H) s)
    (sign : ∀ s∈Ioo 0 H, k s≤0)
    (df : ∀ s∈Ioo 0 H, d s-k s*u s≤ε) (start : u 0≤η)
    {t : ℝ} (ht : t∈Icc 0 H) : u t≤η+ε*t := by
  let w s:=u s-(η+ε*s)
  have dw s (hs : s∈Icc 0 H) : HasDerivWithinAt w (d s-ε) (Icc 0 H) s := by
    simpa only [w,id_eq,mul_one] using (du s hs).sub
      ((((hasDerivAt_id s).const_mul ε).const_add η).hasDerivWithinAt)
  have ini : w 0≤0 := by simpa [w] using sub_nonpos.mpr start
  have cross s (hs : s∈Ioo 0 H) (h : 0<w s) : d s-ε≤0 := by
    have nonneg : 0≤u s := (add_nonneg heta (mul_nonneg herr hs.1.le)).trans (sub_pos.mp h).le
    linarith only [df s hs,mul_nonpos_of_nonpos_of_nonneg (sign s hs) nonneg]
  exact sub_nonpos.mp (HopfSpec.VolumeFlow.barrier time dw ini cross t ht)

/-- Error propagation for an exponential fitted along a decreasing positive gap. -/
theorem decreasing_gap {H a ε η : ℝ} (time : 0≤H) (ha : 0≤a) (hε : 0≤ε)
    {g gd E Ed : ℝ→ℝ}
    (dg : ∀ s∈Icc 0 H, HasDerivWithinAt g (gd s) (Icc 0 H) s)
    (dE : ∀ s∈Icc 0 H, HasDerivWithinAt E (Ed s) (Icc 0 H) s)
    (positive : ∀ s∈Icc 0 H, 0<g s) (decreasing : ∀ s∈Ioo 0 H, gd s≤0)
    (defect : ∀ s∈Ioo 0 H, |(g s)^2*Ed s-a*gd s*E s| ≤ ε*(g s)^2)
    (initial : |E 0-Real.exp (-a/g 0)|≤η) {t : ℝ} (ht : t∈Icc 0 H) :
    |E t-Real.exp (-a/g t)|≤η+ε*t := by
  let K s:=a*gd s/(g s)^2
  let Q s:=Real.exp (-a/g s)
  let u s:=E s-Q s
  let d s:=Ed s-K s*Q s
  have eta : 0≤η := (abs_nonneg _).trans initial
  have sign s (hs : s∈Ioo 0 H) : K s≤0 :=
    div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos ha (decreasing s hs)) (sq_nonneg _)
  have du s (hs : s∈Icc 0 H) : HasDerivWithinAt u (d s) (Icc 0 H) s := by
    have expd : HasDerivWithinAt (fun r => -a/g r) (K s) (Icc 0 H) s := by
      convert (hasDerivWithinAt_const s (Icc 0 H) (-a)).div (dg s hs) (positive s hs).ne' using 1
      dsimp [K]
      ring
    have qd : HasDerivWithinAt Q (K s*Q s) (Icc 0 H) s := by
      simpa only [Q,mul_comm] using expd.exp
    exact (dE s hs).sub qd
  have residual s (hs : s∈Ioo 0 H) : |d s-K s*u s|≤ε := by
    have pos := sq_pos_of_pos (positive s (Ioo_subset_Icc_self hs))
    have eqn : d s-K s*u s=((g s)^2*Ed s-a*gd s*E s)/(g s)^2 := by
      dsimp only [d,u,K]
      field_simp [(positive s (Ioo_subset_Icc_self hs)).ne']; ring
    rw [eqn,abs_div,abs_of_pos pos]
    exact (div_le_iff₀ pos).mpr (defect s hs)
  have hi := upper_bound time hε eta du sign (fun s hs => (abs_le.mp (residual s hs)).2)
    (abs_le.mp initial).2 ht
  have lo := upper_bound (u:=fun s => -u s) (d:=fun s => -d s) time hε eta
    (fun s hs => (du s hs).neg) sign
    (fun s hs => by dsimp only; linarith only [(abs_le.mp (residual s hs)).1])
    (by change -u 0≤η; exact neg_le.mp ((abs_le.mp initial).1)) ht
  exact abs_le.mpr ⟨neg_le.mp lo,hi⟩

/-- Hot physical temperatures specialize the gap estimate to the model ignition function. -/
theorem along_temperature {H a ε η : ℝ} (time : 0≤H) (ha : 0≤a) (hε : 0≤ε)
    {T Td E Ed : ℝ→ℝ}
    (dT : ∀ s∈Icc 0 H, HasDerivWithinAt T (Td s) (Icc 0 H) s)
    (dE : ∀ s∈Icc 0 H, HasDerivWithinAt E (Ed s) (Icc 0 H) s)
    (hot : ∀ s∈Icc 0 H, ignitionTemp<T s) (decreasing : ∀ s∈Ioo 0 H, Td s≤0)
    (defect : ∀ s∈Ioo 0 H, |(T s-ignitionTemp)^2*Ed s-a*Td s*E s| ≤ ε*(T s-ignitionTemp)^2)
    (initial : |E 0-ignition a (T 0)|≤η) {t : ℝ} (ht : t∈Icc 0 H) :
    |E t-ignition a (T t)|≤η+ε*t := by
  rw [ignition,if_pos (hot t ht)]
  rw [ignition,if_pos (hot 0 (left_mem_Icc.mpr time))] at initial
  exact decreasing_gap (g:=fun s => T s-ignitionTemp) time ha hε
    (fun s hs => (dT s hs).sub_const ignitionTemp) dE (fun s hs => sub_pos.mpr (hot s hs))
    decreasing defect initial ht

#print axioms decreasing_gap
#print axioms along_temperature
end HopfSpec.IgnitionFit
