import FixedPhaseReference
import HopfSpec.PhaseTubePassage
import HopfSpec.UnitVariation
import Mathlib.Analysis.Calculus.LocalExtr.Basic

noncomputable section
open Set Filter
namespace HopfSpec.FixedPhaseRight

private theorem balance (a : ℝ) (w : ProfilePoint) :
    profileField a w 2 + profileField a w 3 = rate a * ignition a (w 1) * w 2 := by
  rw [show profileField a w 2 + profileField a w 3 = consumption a (liftProfilePoint w) by
    change profileField a w 2 + (consumption a (liftProfilePoint w) - profileField a w 2) = _
    abel]
  simp [consumption, internal, liftProfilePoint]

/-- Physical-coordinate row of the variational equation, including the reaction term. -/
theorem normal_source {a : ℝ} (ha : 0 < a) (w h : ProfilePoint)
    (hd : DifferentiableAt ℝ (profileField a) w) :
    let y := fderiv ℝ (profileField a) w h
    y 2 + y 3 = rate a * ((deriv (ignition a) (w 1) * h 1) * w 2 + ignition a (w 1) * h 2) := by
  let line := fun t : ℝ => w + t • h
  have anchor : line 0 = w := by simp [line]
  have axis : HasDerivAt line h 0 := by
    simpa [line] using ((hasDerivAt_id (0:ℝ)).smul_const h).const_add w
  have fd := hd.hasFDerivAt.comp_hasDerivAt_of_eq 0 axis anchor.symm
  have xd := hasDerivAt_pi.mp axis
  have eqv := (hasDerivAt_pi.mp fd 2).add (hasDerivAt_pi.mp fd 3)
  have ider := ((ignition_all_smooth ha).differentiable (by norm_num) (w 1)).hasDerivAt
  have q := (((ider.comp_of_eq 0 (xd 1) (congrFun anchor.symm 1)).mul (xd 2)).const_mul (rate a))
  have eqfun : (fun t => (profileField a (line t)) 2 + (profileField a (line t)) 3) =
      (fun t => rate a * (ignition a (line t 1) * line t 2)) := by
    funext t; rw [balance, mul_assoc]
  change HasDerivAt (fun t => (profileField a (line t)) 2 + (profileField a (line t)) 3) _ 0 at eqv
  rw [eqfun] at eqv
  simpa [Function.comp_def, anchor] using eqv.unique q

theorem cold_normal_row {a : ℝ} (ha : 0 < a) {w : ProfilePoint}
    (cold : w 1 ≤ ignitionTemp) (h : ProfilePoint) :
    let y := fderiv ℝ (profileField a) w h
    y 2 + y 3 = 0 := by
  by_cases hd : DifferentiableAt ℝ (profileField a) w
  · have z : ignition a (w 1) = 0 := by simp [ignition, not_lt.mpr cold]
    have mn : IsLocalMin (ignition a) (w 1) := by
      apply Filter.Eventually.of_forall
      intro x
      rw [z]; unfold ignition; split <;> positivity
    simpa [mn.deriv_eq_zero, z] using normal_source ha w h hd
  · simp [fderiv_zero_of_not_differentiableAt hd]

/-- A terminal covector (0,0,1,1) pulls back unchanged along a cold interval. -/
theorem cold_transport {a l r : ℝ} (ha : 0 < a) {W Y : ℝ → ProfilePoint}
    (cold : ∀ t ∈ Icc l r, W t 1 ≤ ignitionTemp)
    (dY : solvesOn (fun t h => fderiv ℝ (profileField a) (W t) h) Y l r)
    {p q : ℝ} (hp : p ∈ Icc l r) (hq : q ∈ Icc l r) :
    Y p 2 + Y p 3 = Y q 2 + Y q 3 := by
  have dz t (ht : t ∈ Icc l r) : HasDerivWithinAt (fun x => Y x 2 + Y x 3) 0 (Icc l r) t := by
    rw [← cold_normal_row ha (cold t ht) (Y t)]
    exact (hasDerivWithinAt_pi.mp (dY t ht) 2).add (hasDerivWithinAt_pi.mp (dY t ht) 3)
  have b := (convex_Icc l r).norm_image_sub_le_of_norm_hasDerivWithin_le dz
    (C := (0:ℝ)) (by simp) hq hp
  exact sub_eq_zero.mp (norm_le_zero_iff.mp (by simpa using b))

def source (x y : ProfilePoint) : ℝ :=
  rate leftParam * ((deriv (ignition leftParam) (x 1) * y 1) * x 2 + ignition leftParam (x 1) * y 2)

def PhaseVariation (W : ℝ → ProfilePoint) (s τ : ℝ) : Prop :=
  ∃ T : ℝ → StateOperator, T 0 = ContinuousLinearMap.id ℝ ProfilePoint ∧
    (∀ h, solvesOn (fun t y => fderiv ℝ (profileField leftParam) (W (s+t)) y)
      (fun t => T t h) 0 1) ∧
    (∀ h, T 1 h 2 + T 1 h 3 = T (τ-s) h 2 + T (τ-s) h 3) ∧
    ∀ h, T 1 h 2 + T 1 h 3 - (h 2+h 3) =
      ∫ t in (0:ℝ)..(τ-s), source (W (s+t)) (T t h)

private theorem fundamental {W : ℝ → ProfilePoint} {s τ : ℝ}
    (ord : τ-s ∈ unitSegment)
    (vol : ∀ t ∈ Icc s (s+1), 0 < W t 0)
    (ct : ContinuousOn W (Icc s (s+1)))
    (cold : ∀ t ∈ Icc τ (s+1), W t 1 ≤ ignitionTemp) : PhaseVariation W s τ := by
  let A t := fderiv ℝ (profileField leftParam) (W (s+t))
  have tr : MapsTo (fun t : ℝ => s+t) unitSegment (Icc s (s+1)) :=
    fun t ht => ⟨le_add_of_nonneg_right ht.1,add_le_add_left ht.2 s⟩
  have cf : ContinuousOn (fun t => fderiv ℝ (profileField leftParam) (W t)) (Icc s (s+1)) := by
    intro t ht
    have sm := ig_profile_smooth (by norm_num [leftParam] : 0<leftParam) (vol t ht)
    exact (sm.fderiv_right (m := 0) (by norm_num)).continuousAt.comp_continuousWithinAt (ct t ht)
  have cj : ContinuousOn A unitSegment := cf.comp (continuous_const.add continuous_id).continuousOn tr
  obtain ⟨k,hk⟩ := (isCompact_Icc : IsCompact unitSegment).exists_bound_of_continuousOn cj
  obtain ⟨T,idT,_,ode⟩ := unit_linear_flow_bound (Real.toNNReal k) A cj
    (fun t ht => (hk t ht).trans (Real.le_coe_toNNReal _))
  have stop (h : ProfilePoint) : T 1 h 2 + T 1 h 3 = T (τ-s) h 2 + T (τ-s) h 3 := by
    have sub : Icc (τ-s) 1 ⊆ unitSegment := Icc_subset_Icc_left ord.1
    exact cold_transport (by norm_num [leftParam]) (W := fun t => W (s+t))
      (Y := fun t => T t h)
      (fun t (ht : t ∈ Icc (τ-s) 1) => cold _ ⟨by linarith only [ht.1],by linarith only [ht.2]⟩)
      (fun t ht => (ode h t (sub ht)).mono sub) (right_mem_Icc.mpr ord.2) (left_mem_Icc.mpr ord.2)
  refine ⟨T,idT,ode,stop,?_⟩
  intro h
  let g t := T t h 2 + T t h 3
  let q t := source (W (s+t)) (T t h)
  have cs : ContinuousOn (fun t => T t h) unitSegment := fun t ht => (ode h t ht).continuousWithinAt
  have row t (ht : t ∈ unitSegment) : A t (T t h) 2 + A t (T t h) 3 = q t :=
    normal_source (by norm_num [leftParam]) _ _
      ((ig_profile_smooth (by norm_num [leftParam]) (vol _ (tr ht))).differentiableAt (by norm_num))
  have qa := cj.clm_apply cs
  have cq : ContinuousOn q unitSegment :=
    (((continuous_apply (2:Fin 4)).comp_continuousOn qa).add
      ((continuous_apply (3:Fin 4)).comp_continuousOn qa)).congr (fun t ht => (row t ht).symm)
  have d t (ht : t ∈ unitSegment) : HasDerivWithinAt g (q t) unitSegment t := by
    rw [← row t ht]
    exact (hasDerivWithinAt_pi.mp (ode h t ht) 2).add (hasDerivWithinAt_pi.mp (ode h t ht) 3)
  have sub : Icc 0 (τ-s) ⊆ unitSegment := Icc_subset_Icc_right ord.2
  have integral := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (f := g) (f' := q)
    ord.1 (fun t ht => (d t (sub ht)).continuousWithinAt.mono sub)
    (fun t ht => (d t (sub ⟨ht.1.le,ht.2.le⟩)).hasDerivAt (Icc_mem_nhds ht.1 (ht.2.trans_le ord.2)))
    ((cq.mono sub).intervalIntegrable_of_Icc ord.1)
  rw [stop]
  simpa [g, q, idT] using integral.symm

/-- On the same physical profile the adjoint terminal data reach ignition exactly.
The remaining integration interval from the volume marker has length < 151/500. -/
theorem selected_cold_transport {c : CutoffPoint} (hc : c ∈ PhaseTube.selectedBox) :
    ∃ W : ℝ → ProfilePoint, ∃ s ∈ Ioo (-(501/500):ℝ) (-1),
    ∃ τ ∈ Ioo (-79/100:ℝ) (-7/10),
      W 0 = coldSlice reverseColdFlux c ∧
      (∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt W (profileField leftParam (W t)) (Ici (-(501/500))) t) ∧
      W s 0 = marker ∧ W τ 1 = ignitionTemp ∧ 0 < τ-s ∧ τ-s < 151/500 ∧
      τ < s+1 ∧ W (s+1) 2 + W (s+1) 3 = 1 ∧
      tailEnergy (freshCoordinates (W (s+1))) ≤ (1/2000:ℝ)^2 ∧
      (∀ t ∈ Icc τ (s+1), W t 1 ≤ ignitionTemp) ∧ PhaseVariation W s τ ∧
      ∀ Y : ℝ → ProfilePoint, solvesOn (fun t h => fderiv ℝ (profileField leftParam) (W t) h) Y τ (s+1) →
        ∀ t ∈ Icc τ (s+1), Y t 2 + Y t 3 = Y (s+1) 2 + Y (s+1) 3 := by
  obtain ⟨w,old⟩ := reverse_cold_certificate leftParam (PhaseTube.selected_subset hc)
  obtain ⟨P,ext⟩ := cold_mesh_extend_profile (PhaseTube.selected_subset hc) old
  obtain ⟨W,s,hs,same,ode,hit,_,unique,_,_,⟨τ,hτ,ign,_,early⟩,late,energy⟩ :=
    PhaseTube.phase_extension hc old ext
  have finish : s+1 ≤ 0 := by linarith only [hs.2]
  have ord : τ < s+1 := by linarith only [hτ.2,hs.1]
  have cold t (ht : t ∈ Icc τ (s+1)) : W t 1 ≤ ignitionTemp := by
    by_cases before : t ≤ -(1/10:ℝ)
    · rcases ht.1.eq_or_lt with eq | lt
      · rw [← eq, ign]
      · exact (early t ⟨lt,before⟩).le
    · have after : -(1/10:ℝ) ≤ t := (not_le.mp before).le
      rw [same after]
      by_cases last : -reverseColdTime ≤ t
      · rw [ext.1 last]
        exact (old.2.2.1 t ⟨last,ht.2.trans finish⟩).2.2.1
      · have q := (ext.2.2.1 (-t) ⟨by linarith only [not_le.mp last],by linarith only [after]⟩).2.2
        simpa using q
  have anchor : W 0 = coldSlice reverseColdFlux c := by
    rw [same (show (0:ℝ) ∈ Ici (-(1/10:ℝ)) by norm_num),
      ext.1 (show (0:ℝ) ∈ Ici (-reverseColdTime) by norm_num [reverseColdTime])]
    exact old.1.1
  have cont : ContinuousOn W (Icc s (s+1)) := fun t ht =>
    (ode t (hs.1.le.trans ht.1)).continuousWithinAt.mono (fun _ h => hs.1.le.trans h.1)
  have last := (norm_le_pi_norm (freshCoordinates (W (s+1))) 0).trans
    (norm_le_of_tailEnergy (by norm_num : (0:ℝ) ≤ 1/2000) energy)
  change |W (s+1) 0 - 1| ≤ 1/2000 at last
  have endvol : marker ≤ W (s+1) 0 := by linarith only [(abs_le.mp last).1,marker_bounds.2]
  have vol t (ht : t ∈ Icc s (s+1)) : 0 < W t 0 := by
    have mp : 0 < marker := by linarith only [marker_bounds.1]
    by_contra! bad
    have cs : ContinuousOn (fun t => W t 0) (Icc t (s+1)) :=
      (continuous_apply (0:Fin 4)).comp_continuousOn (cont.mono (Icc_subset_Icc_left ht.1))
    obtain ⟨b,hb,eqn⟩ := intermediate_value_Icc ht.2 cs (show marker ∈ Icc (W t 0) (W (s+1) 0) from
      ⟨bad.trans mp.le,endvol⟩)
    have bs := unique b ⟨hs.1.le.trans (ht.1.trans hb.1),hb.2.trans finish⟩ eqn
    have ts : t = s := le_antisymm (bs ▸ hb.1) ht.1
    rw [ts,hit] at bad
    exact (not_le_of_gt mp) bad
  refine ⟨W,s,hs,τ,hτ,anchor,ode,hit,ign,by linarith only [hτ.1,hs.2],
    by linarith only [hτ.2,hs.1],ord,(late _ ⟨le_rfl,finish⟩).2,energy,cold,
    fundamental ⟨by linarith only [hs.2,hτ.1],by linarith only [ord]⟩ vol cont cold,?_⟩
  exact fun Y dY t ht => cold_transport (by norm_num [leftParam]) cold dY ht (right_mem_Icc.mpr ord.le)

open FixedPhaseReference

/-- Three fixed physical coordinates for the signed right block of the phase matrix. -/
def top : Matrix (Fin 3) (Fin 3) ℝ := fun i k => reference (i.castAdd 2) (Fin.natAdd 2 k)

private def topQ : Matrix (Fin 3) (Fin 3) ℚ := fun i k => reference (i.castAdd 2) (Fin.natAdd 2 k)

def lift (d u : Fin 3 → ℝ) : ProfilePoint :=
  ![u 0, u 1, u 2, -(d 0*u 0 + d 1*u 1 + (1+d 2)*u 2)]

def pairing (d : Fin 3 → ℝ) (y : ProfilePoint) : ℝ :=
  d 0*y 0 + d 1*y 1 + (1+d 2)*y 2 + y 3

theorem graph_iff (d : Fin 3 → ℝ) (y : ProfilePoint) :
    pairing d y = 0 ↔ y = lift d (fun i => y i.castSucc) := by
  constructor
  · intro he; funext i; fin_cases i <;> try rfl
    change y 3 = -(d 0*y 0 + d 1*y 1 + (1+d 2)*y 2)
    unfold pairing at he; linarith
  · intro he
    have eq := congrFun he 3
    change y 3 = -(d 0*y 0 + d 1*y 1 + (1+d 2)*y 2) at eq
    unfold pairing; linarith

theorem top_bijective : Function.Bijective (Matrix.mulVec (top : Matrix (Fin 3) (Fin 3) ℝ)) := by
  have inj : Function.Injective (Matrix.mulVec (top : Matrix (Fin 3) (Fin 3) ℝ)) := by
    apply Matrix.mulVec_injective_iff_isUnit.2
    rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero, Matrix.det_fin_three]
    unfold top
    norm_cast
    decide +kernel
  exact ⟨inj, (LinearMap.injective_iff_surjective (f := (top : Matrix (Fin 3) (Fin 3) ℝ).mulVecLin)).mp inj⟩

private theorem lift_top (d u : Fin 3 → ℝ) (i : Fin 3) : lift d u i.castSucc = u i := by
  fin_cases i <;> rfl

theorem graph_coordinates (d : Fin 3 → ℝ) (y : ProfilePoint) :
    pairing d y = 0 ↔ ∃! p, lift d (top.mulVec p) = y := by
  constructor
  · intro hy
    obtain ⟨p,hp⟩ := top_bijective.2 (fun i : Fin 3 => y i.castSucc)
    refine ⟨p,(congrArg (lift d) hp).trans ((graph_iff d y).mp hy).symm,?_⟩
    intro q hq
    apply top_bijective.1
    rw [hp]; funext i
    exact (lift_top d (top.mulVec q) i).symm.trans (congrFun hq i.castSucc)
  · rintro ⟨p,rfl,_⟩
    change _ + -_ = 0
    exact add_neg_cancel _

private theorem budgets (k : Fin 3) :
    (|top 0 k| + |top 1 k| + |top 2 k|)/100 +
      |top 2 k + (reference 3 (Fin.natAdd 2 k) : ℝ)| ≤ 1/64 := by
  have cert : ∀ j : Fin 3, (|topQ 0 j| + |topQ 1 j| + |topQ 2 j|)/100 +
      |topQ 2 j + reference 3 (Fin.natAdd 2 j)| ≤ 1/64 := by decide +kernel
  have h := (Rat.cast_le (K := ℝ)).2 (cert k)
  simpa only [top, topQ, Rat.cast_add, Rat.cast_div, Rat.cast_abs, Rat.cast_one, Rat.cast_ofNat] using h

set_option maxHeartbeats 800000 in
/-- The three graph columns in the actual hyperplane satisfy the previous certificate's
entrywise tolerance if the three normalized normal errors are at most one percent. -/
theorem right_entry_error (d : Fin 3 → ℝ) (hd : ∀ i, |d i| ≤ 1/100) (i : Fin 4) (k : Fin 3) :
    |lift d (fun j => top j k) i - (reference i.castSucc (Fin.natAdd 2 k) : ℝ)| ≤ 1/64 := by
  have term (j : Fin 3) : |d j * top j k| ≤ |top j k|/100 := by
    rw [abs_mul,div_eq_inv_mul]; exact mul_le_mul_of_nonneg_right (by simpa [one_div] using hd j) (abs_nonneg _)
  fin_cases i
  · change |top 0 k-top 0 k| ≤ (1/64:ℝ); simp
  · change |top 1 k-top 1 k| ≤ (1/64:ℝ); simp
  · change |top 2 k-top 2 k| ≤ (1/64:ℝ); simp
  change |-(d 0*top 0 k + d 1*top 1 k + (1+d 2)*top 2 k) - (reference 3 (Fin.natAdd 2 k):ℝ)| ≤ _
  rw [show -(d 0*top 0 k + d 1*top 1 k + (1+d 2)*top 2 k) -
      (reference 3 (Fin.natAdd 2 k):ℝ) = -(d 0*top 0 k + d 1*top 1 k + d 2*top 2 k +
      (top 2 k + (reference 3 (Fin.natAdd 2 k):ℝ))) by ring,abs_neg]
  linarith only [abs_add_le (d 0*top 0 k) (d 1*top 1 k),
    abs_add_le (d 0*top 0 k+d 1*top 1 k) (d 2*top 2 k),
    abs_add_le (d 0*top 0 k+d 1*top 1 k+d 2*top 2 k) (top 2 k+(reference 3 (Fin.natAdd 2 k):ℝ)),
    term 0, term 1, term 2, budgets k]

/-- Full-unit variational identity with the terminal cold plane imposed at fixed time one. -/
theorem unit_variation_at_cold_cutoff {W : ℝ → ProfilePoint}
    (vol : ∀ t∈Icc (0:ℝ) 1, 0<W t 0) (ct : ContinuousOn W (Icc 0 1))
    (cold : W 1 1 ≤ ignitionTemp) : PhaseVariation W 0 1 := by
  apply fundamental (by norm_num [unitSegment]) (by simpa using vol) (by simpa using ct)
  intro t ht
  have ht' : t=1 := by rcases ht with ⟨l,r⟩; linarith
  simpa [ht'] using cold

#print axioms unit_variation_at_cold_cutoff
#print axioms normal_source
#print axioms cold_normal_row
#print axioms selected_cold_transport
#print axioms cold_transport
#print axioms graph_iff
#print axioms top_bijective
#print axioms graph_coordinates
#print axioms right_entry_error
end HopfSpec.FixedPhaseRight
