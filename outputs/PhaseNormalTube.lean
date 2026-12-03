import PhaseNormalBounds
import HopfSpec.TubeJacobian

noncomputable section
open Set Metric
namespace HopfSpec.PhaseNormal
open PhaseTube

private def timeCap (i : ℕ) : ℚ := 501/500 - (i:ℚ)/200
private def stepInv (i : ℕ) : ℕ := if i<200 then 200 else 500
def rowTest (i : ℕ) (d : Row) : Prop :=
  (-(2/5:ℚ) ≤ lower d d.x) ∧ upper d d.x ≤ 0 ∧
  -(1/4:ℚ) ≤ lower d d.y ∧ upper d d.y ≤ 1/4 ∧
  0 ≤ lower d d.j ∧ upper d d.j ≤ 7/100 ∧ rQ d ≤ 1/100 ∧
  (upper d d.y-41/10000)*(8+104*timeCap i) ≤ 25/12 ∧
  stepInv i = d.invStep

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem table : ∀ i : Fin 201, rowTest i.val (row i.val) := by
  unfold rowTest
  decide +kernel

private theorem strip {d : Row} {q : ℝ} (hq : q ∈ Icc 0 1) {u : ProfilePoint}
    (hu : ‖u-path d q‖ ≤ (rQ d:ℝ)) (k : Fin 4) :
    (lower d (pol d k):ℝ) ≤ u k ∧ u k ≤ (upper d (pol d k):ℝ) := by
  have v := abs_le.mp (val_tail (pol d k) hq)
  have h := abs_le.mp ((norm_le_pi_norm (u-path d q) k).trans hu)
  change -((rQ d:ℝ))≤u k-val (pol d k) q/den ∧ u k-val (pol d k) q/den≤(rQ d:ℝ) at h
  norm_num [lower,upper,rQ,den,List.headD] at h v ⊢
  constructor <;> linarith only [h.1,h.2,v.1,v.2]

theorem clock_cover {n : ℕ} {r : ℝ} (hn : 0<n) (hr : r ∈ Icc (clock 0) (clock n)) :
    ∃ i<n, r ∈ Icc (clock i) (clock (i+1)) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : clock n≤r
    · exact ⟨n,by omega,h,hr.2⟩
    · have p : 0<n := Nat.pos_of_ne_zero (fun eqn => h (eqn ▸ hr.1))
      obtain ⟨i,hi,part⟩ := ih p ⟨hr.1,(not_le.mp h).le⟩
      exact ⟨i,by omega,part⟩

theorem checked_row_band {i : ℕ} (hi : i<201) {d : Row} (cert : rowTest i d) {r t : ℝ} (hr : r ∈ Icc (clock i) (clock (i+1)))
    (ht : 0 ≤ t) (off : t ≤ 501/500-r) {u : ProfilePoint}
    (hu : ‖u-path d ((r-clock i)*d.invStep)‖ ≤ (rQ d:ℝ)) :
    Band (chart u) ∧ Envelope (chart u) t := by
  obtain ⟨x0,x1,e0,e1,j0,j1,rad,chem,inv⟩ := cert
  have hclk : clock i = (i:ℝ)/200 := by simp [clock,show i≤200 by omega]
  have width : (clock (i+1)-clock i)*(d.invStep:ℝ)=1 := by
    change (clock (i+1)-clock i)*(d.invStep:ℝ)=1
    rw [← inv]
    by_cases h : i<200
    · simp [stepInv,h,clock,show i+1≤200 by omega,show i≤200 by omega]; ring
    · have eq : i=200 := by omega
      subst i; norm_num [stepInv,clock]
  have hq : (r-clock i)*(d.invStep:ℝ) ∈ Icc 0 1 := ⟨mul_nonneg (sub_nonneg.mpr hr.1) (Nat.cast_nonneg _),
    width ▸ mul_le_mul_of_nonneg_right (sub_le_sub_right hr.2 _) (Nat.cast_nonneg _)⟩
  have X : (lower d d.x:ℝ)≤u 0 ∧ u 0≤(upper d d.x:ℝ) := strip hq hu 0
  have E : (lower d d.y:ℝ)≤u 1 ∧ u 1≤(upper d d.y:ℝ) := strip hq hu 1
  have J : (lower d d.j:ℝ)≤u 2 ∧ u 2≤(upper d d.j:ℝ) := strip hq hu 2
  have z := (norm_le_pi_norm (u-path d ((r-clock i)*d.invStep)) 3).trans hu
  change |u 3-val [] _/den| ≤ (rQ d:ℝ) at z
  simp only [val,zero_div,sub_zero] at z
  have cast {p q : ℚ} (h : p≤q) : (p:ℝ)≤q := Rat.cast_le.mpr h
  have X0 := cast x0; have X1 := cast x1; have E0 := cast e0; have E1 := cast e1
  have J0 := cast j0; have J1 := cast j1; have R := cast rad; have C := cast chem
  change (upper d d.y-41/10000:ℚ)*(8+104*timeCap i) ≤ 25/12 at chem
  dsimp only [timeCap] at C
  push_cast at X0 X1 E0 E1 J0 J1 R C
  change -(2/5:ℝ)≤(lower d d.x:ℝ) at X0
  have X' : -(2/5:ℝ)≤u 0 ∧ u 0≤0 := ⟨X0.trans X.1,X.2.trans X1⟩
  have E' : -(1/4:ℝ)≤u 1 ∧ u 1≤1/4 := ⟨E0.trans E.1,E.2.trans E1⟩
  have J' : 0≤u 2 ∧ u 2≤7/100 := ⟨J0.trans J.1,J.2.trans J1⟩
  have Z := abs_le.mp (z.trans R)
  constructor
  · constructor
    · change 3/5≤1+u 0 ∧ 1+u 0≤1; constructor <;> linarith only [X'.1,X'.2]
    · change |freshEnergy+u 1-freshEnergy|≤1/4; simpa using abs_le.mpr E'
    · change |1+u 3/10-u 2|≤11/10; apply abs_le.mpr; constructor <;> linarith only [Z.1,Z.2,J'.1,J'.2]
    · change |u 2|≤7/100; rw [abs_of_nonneg J'.1]; exact J'.2
    · change |1+u 3/10-u 2+u 2-1|≤1/1000; apply abs_le.mpr; constructor <;> linarith only [Z.1,Z.2]
  · change (freshEnergy+u 1-ignitionTemp)*(8+104*t)≤25/12 ∧ freshEnergy+u 1-ignitionTemp≤1/4
    unfold freshEnergy ignitionTemp
    refine ⟨?_,by linarith only [E'.2]⟩
    by_cases neg : 623/10000+u 1-83/1250≤0
    · exact (mul_nonpos_of_nonpos_of_nonneg neg (by linarith)).trans (by norm_num)
    · have lowerT : (i:ℝ)/200≤r := hclk ▸ hr.1
      apply le_trans _ C
      apply mul_le_mul
      · linarith only [E.2]
      · linarith only [lowerT,off]
      · linarith
      · linarith only [E.2,not_le.mp neg]

private theorem near_fresh {w : ProfilePoint} (b : Band w) : dist w freshPoint ≤ 2/5 := by
  apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤2/5)).2
  intro i; fin_cases i
  · change |w 0-1|≤2/5; apply abs_le.mpr; constructor <;> linarith only [b.volume.1,b.volume.2]
  · exact b.energy.trans (by norm_num)
  · change |w 2-1|≤2/5; apply abs_le.mpr; constructor <;>
      linarith only [(abs_le.mp b.balance).1,(abs_le.mp b.balance).2,(abs_le.mp b.flux).1,(abs_le.mp b.flux).2]
  · change |w 3-0|≤2/5; rw [sub_zero]; exact b.flux.trans (by norm_num)

/-- Uniqueness in the available Lipschitz tube, even if only the comparison solution
comes with an a priori enclosure. Both physical orbits have the same cutoff state. -/
private theorem same {W f : ℝ → ProfilePoint} {s : ℝ} (hs : s≤0)
    (wf : solvesOn (fun _ => profileField leftParam) W s 0)
    (ff : solvesOn (fun _ => profileField leftParam) f s 0)
    (safe : ∀ t ∈ Icc s 0, dist (f t) freshPoint ≤ 2/5) (anchor : W 0=f 0) :
    EqOn W f (Icc s 0) := by
  let g t := dist (W t) (f t)
  have g0 : g 0=0 := by simp [g,anchor]
  have ct : ContinuousOn g (Icc s 0) := fun t ht =>
    (wf t ht).continuousWithinAt.dist (ff t ht).continuousWithinAt
  have lip : LipschitzOnWith 200 (profileField leftParam) stateBall :=
    (convex_closedBall ..).lipschitzOnWith_of_nnnorm_fderiv_le (fun x hx =>
      (ig_profile_smooth (by norm_num [leftParam] : 0<leftParam) (by
        have b := (dist_le_pi_dist x freshPoint 0).trans (show dist x freshPoint≤1/2 from hx)
        change |x 0-1|≤1/2 at b; linarith only [(abs_le.mp b).1])).differentiableAt (by norm_num))
      (fun x hx => NNReal.coe_le_coe.mp (field_tube_bounds hx).2)
  have agree {p : ℝ} (hp : p ∈ Icc s 0) (small : ∀ t∈Icc p 0, g t≤1/10) : EqOn W f (Icc p 0) := by
    have sub := Icc_subset_Icc_left (b := (0:ℝ)) hp.1
    have a t (ht : t∈Icc p 0) := (wf t (sub ht)).mono sub
    have b t (ht : t∈Icc p 0) := (ff t (sub ht)).mono sub
    apply ODE_solution_unique_of_mem_Icc_left (s := fun _ => stateBall) (v := fun _ => profileField leftParam)
      (fun _ _ => lip) (fun t ht => (a t ht).continuousWithinAt)
      (fun t ht => (a t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht)) _
      (fun t ht => (b t ht).continuousWithinAt)
      (fun t ht => (b t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht)) _ anchor
    · intro t ht; exact (dist_triangle ..).trans (add_le_add (small _ (Ioc_subset_Icc_self ht))
        (safe _ (sub (Ioc_subset_Icc_self ht))) |>.trans (by norm_num))
    · intro t ht; exact (safe _ (sub (Ioc_subset_Icc_self ht))).trans (by norm_num)
  have cross {t : ℝ} (ht : t∈Icc s 0) (gt : 1/10≤g t) :
      ∃ x ∈ Icc t 0, g x=1/10 := intermediate_value_Icc' ht.2
        (ct.mono (Icc_subset_Icc_left ht.1)) (show 1/10 ∈ Icc (g 0) (g t) from ⟨by rw [g0]; norm_num,gt⟩)
  apply agree (left_mem_Icc.mpr hs)
  intro t ht; by_contra! bad
  let S := {x ∈ Icc s 0 | g x=1/10}
  have compact : IsCompact S := isCompact_Icc.of_isClosed_subset
    (isClosed_Icc.isClosed_eq ct continuousOn_const) (fun _ h => h.1)
  obtain ⟨x,hx,eqx⟩ := cross ht bad.le
  obtain ⟨p,hp,maxp⟩ := compact.exists_isMaxOn (show S.Nonempty from ⟨x,⟨ht.1.trans hx.1,hx.2⟩,eqx⟩)
    (continuousOn_id (s := S))
  have stop : ∀ y∈Icc p 0, g y≤1/10 := by
    intro y hy; by_contra! gt
    obtain ⟨z,hz,eqz⟩ := cross ⟨hp.1.1.trans hy.1,hy.2⟩ gt.le
    have zp : z≤p := maxp (show z∈S from ⟨⟨hp.1.1.trans (hy.1.trans hz.1),hz.2⟩,eqz⟩)
    have yp := le_antisymm (hz.1.trans zp) hy.1
    exact gt.ne' (yp ▸ hp.2)
  have eqp := agree hp.1 stop (left_mem_Icc.mpr hp.1.2)
  have zz : g p=0 := by simp [g,eqp]
  linarith only [zz,hp.2]

theorem physical_tube {c : CutoffPoint} (hc : c ∈ selectedBox) {W : ℝ → ProfilePoint}
    {s : ℝ} (hs : s∈Ioo (-(501/500):ℝ) (-1)) (anchor : W 0=coldSlice reverseColdFlux c)
    (odeW : ∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt W (profileField leftParam (W t)) (Ici (-(501/500))) t) :
    (∀ t∈unitSegment, Band (W (s+t)) ∧ Envelope (W (s+t)) t) ∧
      ∃ u : ℝ → ProfilePoint, EqOn W (fun ξ => chart (u (-ξ))) (Icc s 0) ∧
        ∀ i<201, ∀ r∈Icc (clock i) (clock (i+1)),
          ‖u r-path (row i) ((r-clock i)*(row i).invStep)‖ ≤ (rQ (row i):ℝ) := by
  obtain ⟨u,init,ode,tube⟩ := mesh_from_label hc
  let f ξ := chart (u (-ξ))
  have chartB {ξ t : ℝ} (hξ : ξ∈Icc s 0) (ht : 0≤t) (off : t≤501/500+ξ) : Band (f ξ) ∧ Envelope (f ξ) t := by
    have mem : -ξ∈Icc (clock 0) (clock 201) := by
      norm_num [clock]; exact ⟨by linarith only [hξ.2],by linarith only [hs.1,hξ.1]⟩
    obtain ⟨i,hi,part⟩ := clock_cover (by decide : 0<201) mem
    exact checked_row_band hi (table ⟨i,hi⟩) part ht (by linarith) (tube i hi _ part)
  have small t (ht : t∈Icc s 0) := (chartB ht le_rfl (by linarith only [hs.1,ht.1] : 0≤501/500+t)).1
  have sub : Icc s 0 ⊆ Ici (-(501/500):ℝ) := fun _ ht => hs.1.le.trans ht.1
  have ff : solvesOn (fun _ => profileField leftParam) f s 0 := by
    have maps : MapsTo (fun t : ℝ => -t) (Icc s 0) (Icc 0 (501/500)) :=
      fun _ h => ⟨neg_nonneg.mpr h.2,by dsimp; linarith only [h.1,hs.1]⟩
    intro t ht
    have vol : 0<1+u (-t) 0 := lt_of_lt_of_le (by norm_num : (0:ℝ)<3/5) (small t ht).volume.1
    have d := (chart_deriv (ode _ (maps ht)) vol).scomp t (hasDerivAt_neg t).hasDerivWithinAt maps
    simpa [f,Function.comp_def] using d
  have equal := same (by linarith only [hs.2]) (fun t ht => (odeW t (sub ht)).mono sub)
    ff (fun t ht => near_fresh (small t ht)) (by rw [anchor]; simp [f,init,chart,input,coldSlice,freshChart])
  refine ⟨?_,u,equal,tube⟩
  intro t ht
  have mem : s+t∈Icc s 0 := ⟨le_add_of_nonneg_right ht.1,by linarith only [ht.2,hs.2]⟩
  rw [equal mem]; exact chartB mem ht.1 (by linarith only [hs.1])

theorem physical_band {c : CutoffPoint} (hc : c ∈ selectedBox) {W : ℝ → ProfilePoint}
    {s : ℝ} (hs : s∈Ioo (-(501/500):ℝ) (-1)) (anchor : W 0=coldSlice reverseColdFlux c)
    (odeW : ∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt W (profileField leftParam (W t)) (Ici (-(501/500))) t) :
    ∀ t∈unitSegment, Band (W (s+t)) ∧ Envelope (W (s+t)) t :=
  (physical_tube hc hs anchor odeW).1

#print axioms clock_cover
#print axioms checked_row_band
#print axioms physical_tube
#print axioms physical_band
end HopfSpec.PhaseNormal
