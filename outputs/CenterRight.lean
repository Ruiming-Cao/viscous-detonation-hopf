import CenterRows
import CenterSeparation
import PhaseNormal

noncomputable section
open Set Metric
namespace HopfSpec.ShootingCenter
open PhaseTube PhaseNormal FixedPhaseRight
set_option maxRecDepth 8000

def box : Set TailCoord := closedBall label (1/10^15)
def archivedPhase : ProfilePoint := fun k => (phaseQ k:ℝ)
private def inlet (b : TailCoord) : ProfilePoint := ![b 0,b 1,b 2,0]

private theorem initial {b : TailCoord} (hb : b∈box) :
    ‖inlet b-path (item 0) 0‖≤(((item 0).entry:ℚ)/den:ℚ) := by
  have vals : ∀ k : Fin 3, (pol (item 0) k.castSucc).headD 0=rounded k*10^12 := by decide +kernel
  have ent : (item 0).entry=10^21+10^12 := by decide +kernel
  have rnd : ∀ k, |labelQ k-(rounded k:ℚ)/10^24|≤1/10^24 := by decide +kernel
  have component (k : Fin 3) : |b k-((rounded k:ℝ)/10^24)|≤1/10^15+1/10^24 := by
    have a := (dist_le_pi_dist b label k).trans (show dist b label≤1/10^15 from hb)
    have c := Rat.cast_le (K:=ℝ) |>.mpr (rnd k)
    push_cast at c
    exact (dist_triangle (b k) (label k) ((rounded k:ℝ)/10^24)).trans (add_le_add a c)
  rw [ent]
  apply (pi_norm_le_iff_of_nonneg (by norm_num [den])).2
  intro k
  refine Fin.lastCases ?_ (fun j => ?_) k
  · change |0-val [] 0/den|≤_; norm_num [val,den]
  · have same : inlet b j.castSucc=b j := by fin_cases j <;> rfl
    change |inlet b j.castSucc-val (pol (item 0) j.castSucc) 0/den|≤_
    rw [same,val_zero,vals]
    push_cast
    rw [show (rounded j:ℝ)*1000000000000/den=(rounded j:ℝ)/10^24 by unfold den; push_cast; ring]
    exact (component j).trans (by norm_num [den])

private theorem width {i : ℕ} (hi : i<201) :
    (clock (i+1)-clock i)*((item i).invStep:ℝ)=1 := by
  have inv := (geometry ⟨i,hi⟩).2.2.2.2.2.2.2.2
  change (if i<200 then 200 else 500)=(item i).invStep at inv
  rw [← inv]
  by_cases h : i<200
  · simp [h,clock,show i+1≤200 by omega,show i≤200 by omega]; ring
  · have eq : i=200 := by omega
    subst i; norm_num [clock]

private theorem joint {i : ℕ} (hi : i<200) :
    path (item i) 1=path (item (i+1)) 0 ∧ (rQ (item i):ℝ)=((item (i+1)).entry:ℚ)/den := by
  obtain ⟨a,b,c,e⟩ := of_decide_eq_true (joined hi)
  constructor
  · funext k; unfold path; rw [val_one,val_zero]
    fin_cases k <;> simp [pol,Matrix.cons_val_two,Matrix.cons_val_three,a,b,c]
  · unfold rQ; push_cast; rw [e]

private theorem tail_bounds {b : TailCoord} (hb : b∈box) :
    tailEnergy b≤(1/2000:ℝ)^2 ∧ 0≤b 2 ∧ freshChart b 1 ≤ ignitionTemp := by
  have sm : ∀ i, |labelQ i|≤1/10^8 := by decide +kernel
  have pos : (3/10^10:ℚ)≤labelQ 2 := by decide +kernel
  have distb (i : Fin 3) := (dist_le_pi_dist b label i).trans (show dist b label≤1/10^15 from hb)
  have bb (i : Fin 3) : |b i| ≤ 1/10^7 := by
    have h := Rat.cast_le (K:=ℝ) |>.mpr (sm i)
    push_cast at h
    have a := dist_triangle (b i) (label i) 0
    simp only [Real.dist_eq,sub_zero,label] at a
    have d := distb i
    change |b i-(labelQ i:ℝ)|≤1/10^15 at d
    linarith only [a,h,d]
  have sq (i : Fin 3) : (b i)^2≤(1/10^7:ℝ)^2 := sq_le_sq' (abs_le.mp (bb i)).1 (abs_le.mp (bb i)).2
  have p := Rat.cast_le (K:=ℝ) |>.mpr pos
  push_cast at p
  have d := distb 2
  change |b 2-(labelQ 2:ℝ)|≤1/10^15 at d
  exact ⟨by unfold tailEnergy; linarith only [sq 0,sq 1,sq 2],
    by linarith only [(abs_le.mp d).1,p],
    by change 623/10000+b 1≤83/1250; linarith only [(abs_le.mp (bb 1)).2]⟩

private def endQ (k : Fin 4) : ℚ := ((pol (item 199) k).sum:ℚ)/den
private def endChart : Fin 4 → ℚ := ![1+endQ 0,623/10000+endQ 1,1+endQ 3/10-endQ 2,endQ 2]

private theorem end_bound {v : ProfilePoint} (h : ‖v-path (item 199) 1‖≤(rQ (item 199):ℝ)) :
    dist (chart v) archivedPhase≤11/5000 := by
  have num : ∀ k, |endChart k-phaseQ k|+(11/10)*rQ (item 199)≤11/5000 := by decide +kernel
  have q (i : Fin 4) : |v i-(endQ i:ℝ)|≤(rQ (item 199):ℝ) := by
    have a := (norm_le_pi_norm (v-path (item 199) 1) i).trans h
    change |v i-val (pol (item 199) i) 1/den|≤_ at a
    rw [val_one] at a; simpa [endQ] using a
  have rpos : 0≤(rQ (item 199):ℝ) := (abs_nonneg _).trans (q 0)
  have phys (k : Fin 4) : |chart v k-(endChart k:ℝ)|≤11/10*(rQ (item 199):ℝ) := by
    have q0 := abs_le.mp (q 0); have q1 := abs_le.mp (q 1)
    have q2 := abs_le.mp (q 2); have q3 := abs_le.mp (q 3)
    fin_cases k
    · change |1+v 0-((1+endQ 0:ℚ):ℝ)|≤_
      push_cast; apply abs_le.mpr; constructor <;> linarith only [rpos,q0.1,q0.2]
    · change |623/10000+v 1-((623/10000+endQ 1:ℚ):ℝ)|≤_
      push_cast; apply abs_le.mpr; constructor <;> linarith only [rpos,q1.1,q1.2]
    · change |1+v 3/10-v 2-((1+endQ 3/10-endQ 2:ℚ):ℝ)|≤_
      push_cast; apply abs_le.mpr; constructor <;> linarith only [q2.1,q2.2,q3.1,q3.2]
    · change |v 2-(endQ 2:ℝ)|≤_; linarith only [q 2,rpos]
  apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤11/5000)).2
  intro k
  have n := Rat.cast_le (K:=ℝ) |>.mpr (num k)
  push_cast at n
  have a := dist_triangle (chart v k) (endChart k:ℝ) (phaseQ k:ℝ)
  simp only [Real.dist_eq] at a
  change |chart v k-(phaseQ k:ℝ)|≤_
  linarith only [a,phys k,n]

theorem fixed_segment {b : TailCoord} (hb : b∈box) :
    ∃ W : ℝ → ProfilePoint, W 1=freshChart b ∧ solvesOn (fun _ => profileField leftParam) W 0 1 ∧
      dist (W 0) archivedPhase≤11/5000 ∧ ∀ t∈unitSegment, Band (W t) ∧ Envelope (W t) t := by
  obtain ⟨u,init,ode,tube⟩ := mesh_run item (fun _ h => passes h) (fun _ h => width h)
    (fun _ h => joint h) (initial hb) (n:=200) (by decide)
  norm_num [clock] at init ode
  let W t := chart (u (1-t))
  have maps : MapsTo (fun t : ℝ => 1-t) unitSegment unitSegment :=
    fun _ h => ⟨by dsimp; linarith only [h.2],by dsimp; linarith only [h.1]⟩
  have geom (t : ℝ) (ht : t∈unitSegment) : Band (W t) ∧ Envelope (W t) t := by
    have mem : 1-t∈Icc (clock 0) (clock 200) := by simpa [clock,unitSegment] using maps ht
    obtain ⟨i,hi,part⟩ := clock_cover (by decide : 0<200) mem
    have h201 : i<201 := Nat.lt_trans hi (by decide : 200<201)
    exact checked_row_band h201 (geometry ⟨i,h201⟩) part ht.1 (by linarith) (tube i hi _ part)
  have stop := tube 199 (by decide) (clock 200) (right_mem_Icc.mpr (by norm_num [clock]))
  rw [show (item 199).invStep=200 by decide +kernel] at stop
  norm_num [clock] at stop
  refine ⟨W,by simp [W,init,chart,inlet,freshChart],?_,by simpa [W] using end_bound stop,geom⟩
  intro t ht
  have pos : 0<1+u (1-t) 0 := lt_of_lt_of_le (by norm_num : (0:ℝ)<3/5) (geom t ht).1.volume.1
  have d := (chart_deriv (ode _ (maps ht)) pos).scomp t ((hasDerivAt_id t).const_sub 1).hasDerivWithinAt maps
  simpa [W,Function.comp_def] using d

theorem center_right_block {b : TailCoord} (hb : b∈box) :
    ∃ W : ℝ → ProfilePoint, ∃ T : ℝ → StateOperator, W 1=freshChart b ∧
      solvesOn (fun _ => profileField leftParam) W 0 1 ∧ dist (W 0) archivedPhase≤11/5000 ∧
      T 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ h, solvesOn (fun t y => fderiv ℝ (profileField leftParam) (W t) y) (fun t => T t h) 0 1) ∧
      (∀ h, |normal (T 1) h-(h 2+h 3)|≤39/4000*‖h‖) ∧
      normal (T 1) (axis 3) ∈ Icc (3961/4000) (4039/4000) ∧
      (∀ i, |slopes (T 1) i|≤39/3961) ∧
      (∀ y, normal (T 1) y=0 ↔ ∃! p, lift (slopes (T 1)) (top.mulVec p)=y) ∧
      ∀ i k, |lift (slopes (T 1)) (fun j => top j k) i -
        (FixedPhaseReference.reference i.castSucc (Fin.natAdd 2 k):ℝ)| ≤ 1/64 := by
  obtain ⟨W,anchor,ode,near,geom⟩ := fixed_segment hb
  have var := unit_variation_at_cold_cutoff
    (fun t ht => lt_of_lt_of_le (by norm_num : (0:ℝ)<3/5) (geom t ht).1.volume.1)
    (fun t ht => (ode t ht).continuousWithinAt) (anchor ▸ (tail_bounds hb).2.2)
  obtain ⟨T,init,lin,err⟩ := terminal_error (by norm_num [unitSegment] : (1:ℝ)-0∈unitSegment)
    (by simpa using geom) var
  obtain ⟨den,small⟩ := ratios err
  have nz : normal (T 1) (axis 3)≠0 := ne_of_gt (lt_of_lt_of_le (by norm_num) den.1)
  refine ⟨W,T,anchor,ode,near,init,by simpa using lin,err,den,small,?_,?_⟩
  · intro y; rw [pairing_eq nz y,mul_eq_zero,or_iff_right nz]; exact graph_coordinates ..
  · exact right_entry_error _ (fun i => (small i).trans (by norm_num))

theorem physical_tail {b : TailCoord} (hb : b∈box) :
    ∃ w : ℝ → ProfilePoint, w 0=freshChart b ∧
      (∀ t > 0, rhs leftParam (fun x => liftProfilePoint (w x)) t = 0) ∧ ∀ t ∈ Ici (0:ℝ),
      HasDerivWithinAt w (profileField leftParam (w t)) (Ici 0) t ∧
      admissible (liftProfilePoint (w t)) ∧
      dist (liftProfilePoint (w t)) fresh ≤ 2*(Real.sqrt (tailEnergy b)*Real.exp (-10*t)) :=
  fresh_physical_tail leftParam (tail_bounds hb).1 (tail_bounds hb).2.1

#print axioms fixed_segment
#print axioms center_right_block
#print axioms physical_tail
end HopfSpec.ShootingCenter
