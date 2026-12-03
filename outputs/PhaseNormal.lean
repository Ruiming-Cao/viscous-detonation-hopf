import PhaseNormalTube

noncomputable section
open Set Filter MeasureTheory
open scoped Interval
namespace HopfSpec.PhaseNormal
open FixedPhaseRight

def normal (P : StateOperator) : ProfilePoint →L[ℝ] ℝ :=
  ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 2) +
    ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 3).comp P

def axis (i : Fin 4) : ProfilePoint := Pi.single i 1
def slopes (P : StateOperator) : Fin 3 → ℝ :=
  let n := normal P
  ![n (axis 0)/n (axis 3), n (axis 1)/n (axis 3), n (axis 2)/n (axis 3)-1]

private theorem growth {W : ℝ → ProfilePoint} {s : ℝ} {T : ℝ → StateOperator}
    (geom : ∀ t∈unitSegment, Band (W (s+t)) ∧ Envelope (W (s+t)) t)
    (init : T 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (ode : ∀ h, solvesOn (fun t y => fderiv ℝ (profileField leftParam) (W (s+t)) y)
      (fun t => T t h) 0 1) (h : ProfilePoint) {t : ℝ} (ht : t∈unitSegment) :
    ‖T t h‖ ≤ Real.exp (64*t)*‖h‖ := by
  have est u (hu : u∈unitSegment) := jac_action (geom u hu).1 hu.1 (geom u hu).2 (T u h)
  have g := norm_le_gronwallBound_of_norm_deriv_right_le (fun u hu => (ode h u hu).continuousWithinAt)
    (fun u hu => (ode h u (Ico_subset_Icc_self hu)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hu))
    (le_refl _) (ε := 0) (fun u hu => (est u (Ico_subset_Icc_self hu)).trans_eq (add_zero _).symm) t ht
  simpa [gronwallBound_of_K_ne_0 (by norm_num : (64:ℝ)≠0),init,mul_comm] using g

private theorem integral_budget {L : ℝ} (hL : L∈unitSegment) {f : ℝ → ℝ} {H : ℝ} (hH : 0≤H)
    (bd : ∀ t∈Icc 0 L, |f t| ≤ 39/100*Real.exp (-(40*t))*H) :
    |∫ t in (0:ℝ)..L, f t| ≤ (39/4000)*H := by
  let w t := 39/100*Real.exp (-(40*t))*H
  have cw : Continuous w := by dsimp [w]; fun_prop
  have maj := intervalIntegral.norm_integral_le_of_norm_le (f := f) (g := w)
    (μ := volume) (a := 0) (b := L) (by
      rw [uIoc_of_le hL.1]; apply (ae_restrict_mem measurableSet_Ioc).mono
      exact fun t ht => bd t (Ioc_subset_Icc_self ht)) (cw.intervalIntegrable ..)
  let primitive t := -(39/4000)*Real.exp (-(40*t))*H
  have hd t : HasDerivAt primitive (w t) t := by
    convert ((((hasDerivAt_id t).const_mul 40).neg.exp.const_mul (-(39/4000:ℝ))).mul_const H) using 1
    dsimp [primitive,w]
    ring
  have val := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t (_ : t∈uIcc 0 L) => hd t)
    (cw.intervalIntegrable ..)
  have nonneg : 0≤∫ t in (0:ℝ)..L, w t := intervalIntegral.integral_nonneg hL.1 (fun t _ => by dsimp [w]; positivity)
  rw [abs_of_nonneg nonneg,val] at maj
  simp [primitive] at maj
  nlinarith only [maj,mul_nonneg (Real.exp_pos (-(40*L))).le hH]

theorem terminal_error {W : ℝ → ProfilePoint} {s τ : ℝ} (ord : τ-s∈unitSegment)
    (geom : ∀ t∈unitSegment, Band (W (s+t)) ∧ Envelope (W (s+t)) t) (var : PhaseVariation W s τ) :
    ∃ T : ℝ → StateOperator, T 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ h, solvesOn (fun t y => fderiv ℝ (profileField leftParam) (W (s+t)) y) (fun t => T t h) 0 1) ∧
      ∀ h, |normal (T 1) h-(h 2+h 3)| ≤ 39/4000*‖h‖ := by
  obtain ⟨T,init,ode,_,integral⟩ := var
  refine ⟨T,init,ode,fun h => ?_⟩
  change |T 1 h 2 + T 1 h 3 - (h 2+h 3)| ≤ _
  rw [integral]
  apply integral_budget ord (norm_nonneg h)
  intro t ht
  have mem : t∈unitSegment := ⟨ht.1,ht.2.trans ord.2⟩
  have src := source_decay (geom t mem).1 (geom t mem).2 (T t h)
  apply src.trans
  calc
    _ ≤ 39/100*Real.exp (-(104*t))*(Real.exp (64*t)*‖h‖) :=
      mul_le_mul_of_nonneg_left (growth geom init ode h mem) (by positivity)
    _ = _ := by rw [show -(40*t) = -(104*t)+64*t by ring,Real.exp_add]; ring

theorem ratios {P : StateOperator} (err : ∀ h, |normal P h-(h 2+h 3)| ≤ 39/4000*‖h‖) :
    normal P (axis 3) ∈ Icc (3961/4000) (4039/4000) ∧ ∀ i, |slopes P i| ≤ 39/3961 := by
  let n := normal P
  have unit (i : Fin 4) : ‖axis i‖ = 1 := by simp [axis,Pi.norm_single]
  have er (i : Fin 4) := err (axis i)
  simp only [unit,mul_one] at er
  have last : |n (axis 3)-1|≤39/4000 := by simpa [n,axis,Pi.single_apply] using er 3
  have lo : 3961/4000 ≤ n (axis 3) := by linarith only [(abs_le.mp last).1]
  have pos : 0 < n (axis 3) := by linarith
  have ratio {x : ℝ} (hx : |x|≤39/4000) : |x/n (axis 3)|≤39/3961 := by
    rw [abs_div,abs_of_pos pos,div_le_iff₀ pos]; linarith only [hx,lo]
  have db : ‖axis 2-axis 3‖≤1 := by
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1)).2
    intro i; fin_cases i <;> norm_num +decide [axis,Pi.single_apply]
  have d := (err (axis 2-axis 3)).trans (mul_le_mul_of_nonneg_left db (by norm_num))
  have dd : |n (axis 2)-n (axis 3)|≤39/4000 := by
    simpa [n,axis,Pi.single_apply] using d
  refine ⟨⟨lo,by change n _ ≤ _; linarith only [(abs_le.mp last).2]⟩,?_⟩
  intro i; fin_cases i
  · exact ratio (by simpa [n,axis,Pi.single_apply] using er 0)
  · exact ratio (by simpa [n,axis,Pi.single_apply] using er 1)
  · change |n (axis 2)/n (axis 3)-1|≤_
    rw [← div_self pos.ne' ,← sub_div]; exact ratio dd

theorem pairing_eq {P : StateOperator} (nz : normal P (axis 3) ≠ 0) (y : ProfilePoint) :
    normal P y = (normal P (axis 3)) * pairing (slopes P) y := by
  let n := normal P
  have decomp : y = y 0 • axis 0 + y 1 • axis 1 + y 2 • axis 2 + y 3 • axis 3 := by
    funext i; fin_cases i <;> simp [axis,Pi.single_apply]
  calc
    _ = n (y 0 • axis 0 + y 1 • axis 1 + y 2 • axis 2 + y 3 • axis 3) := congrArg n decomp
    _ = _ := by
      simp only [map_add,map_smul,smul_eq_mul,pairing,slopes,Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two]
      dsimp only [n]; field_simp; ring

/-- The terminal covector of the actual finite-interval variational flow, its
denominator, normalized slopes, and the right columns in reference coordinates. -/
theorem selected_right_block {c : CutoffPoint} (hc : c∈PhaseTube.selectedBox) :
    ∃ W : ℝ → ProfilePoint, ∃ s ∈ Ioo (-(501/500):ℝ) (-1), ∃ T : ℝ → StateOperator,
      W 0=coldSlice reverseColdFlux c ∧ W s 0=marker ∧
      (∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt W (profileField leftParam (W t)) (Ici (-(501/500))) t) ∧
      W (s+1) 2+W (s+1) 3=1 ∧ tailEnergy (freshCoordinates (W (s+1)))≤(1/2000:ℝ)^2 ∧
      T 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ h, solvesOn (fun t y => fderiv ℝ (profileField leftParam) (W (s+t)) y) (fun t => T t h) 0 1) ∧
      (∀ h, |normal (T 1) h-(h 2+h 3)|≤39/4000*‖h‖) ∧
      normal (T 1) (axis 3) ∈ Icc (3961/4000) (4039/4000) ∧
      (∀ i, |slopes (T 1) i|≤39/3961) ∧
      (∀ y, normal (T 1) y=0 ↔ ∃! p, lift (slopes (T 1)) (top.mulVec p)=y) ∧
      ∀ i k, |lift (slopes (T 1)) (fun j => top j k) i -
        (FixedPhaseReference.reference i.castSucc (Fin.natAdd 2 k):ℝ)| ≤ 1/64 := by
  obtain ⟨W,s,hs,τ,_,anchor,ode,hit,_,pos,len,_,cold,energy,_,var,_⟩ := selected_cold_transport hc
  obtain ⟨T,init,lin,err⟩ := terminal_error ⟨pos.le,by linarith only [len]⟩ (physical_band hc hs anchor ode) var
  obtain ⟨den,small⟩ := ratios err
  have nz : normal (T 1) (axis 3)≠0 := ne_of_gt (lt_of_lt_of_le (by norm_num) den.1)
  refine ⟨W,s,hs,T,anchor,hit,ode,cold,energy,init,lin,err,den,small,?_,?_⟩
  · intro y; rw [pairing_eq nz y,mul_eq_zero,or_iff_right nz]; exact graph_coordinates .. 
  · exact right_entry_error _ (fun i => (small i).trans (by norm_num))

#print axioms terminal_error
#print axioms ratios
#print axioms pairing_eq
#print axioms selected_right_block
end HopfSpec.PhaseNormal
