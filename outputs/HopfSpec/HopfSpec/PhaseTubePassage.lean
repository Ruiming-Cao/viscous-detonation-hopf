import HopfSpec.PhaseTubeStep
import HopfSpec.PhaseTubeData

noncomputable section
open Set Metric
open scoped ContDiff
namespace HopfSpec.PhaseTube

theorem val_one (p : Poly) : val p 1=(p.sum:ℝ) := by
  induction p with
  | nil => simp [val]
  | cons a p ih => simp [val,ih]
theorem val_zero (p : Poly) : val p 0=(p.headD 0:ℝ) := by cases p <;> simp [val]

def clock (i : ℕ) : ℝ := if i≤200 then i/200 else 1+((i:ℝ)-200)/500

private theorem clock_mono : Monotone clock := by
  intro i j hij
  have h : (i:ℝ)≤j := by exact_mod_cast hij
  unfold clock
  split_ifs with a b c
  · linarith only [h]
  · have aa : (i:ℝ)≤200 := by exact_mod_cast a
    have bb : 200≤(j:ℝ) := by exact_mod_cast (by omega : 200≤j)
    linarith only [aa,bb]
  · omega
  · linarith only [h]

theorem row_physical_step {d : Row} (hc : checked d=true) {l h : ℝ}
    (width : (h-l)*(d.invStep:ℝ)=1) {x : ProfilePoint}
    (hx : ‖x-path d 0‖≤((d.entry:ℚ)/den:ℚ)) :
    ∃ v : ℝ → ProfilePoint, v l=x ∧ solvesOn (fun _ => actual) v l h ∧
      ∀ t ∈ Icc l h, ‖v t-path d ((t-l)*d.invStep)‖≤(rQ d:ℝ) := by
  obtain ⟨u,init,ode,tube⟩ := exact_step hc hx
  have hp : 0<(d.invStep:ℝ) := by exact_mod_cast (of_decide_eq_true hc).1
  let f (t : ℝ) := (t-l)*(d.invStep:ℝ)
  have maps : MapsTo f (Icc l h) (Icc 0 1) := by
    intro t ht
    exact ⟨mul_nonneg (sub_nonneg.mpr ht.1) hp.le,width ▸ mul_le_mul_of_nonneg_right (sub_le_sub_right ht.2 l) hp.le⟩
  refine ⟨fun t => u (f t),by simpa [f] using init,?_,fun t ht => tube _ (maps ht)⟩
  intro t ht
  have dd : HasDerivAt f (d.invStep:ℝ) t := by
    simpa [f] using (((hasDerivAt_id t).sub_const l).mul_const (d.invStep:ℝ))
  have q := (ode _ (maps ht)).scomp t dd.hasDerivWithinAt maps
  simpa [Function.comp_def,smul_smul,hp.ne'] using q

theorem mesh_run (rows : ℕ → Row)
    (pass : ∀ i<201, checked (rows i)=true)
    (width : ∀ i<201, (clock (i+1)-clock i)*((rows i).invStep:ℝ)=1)
    (join : ∀ i<200, path (rows i) 1=path (rows (i+1)) 0 ∧
      (rQ (rows i):ℝ)=((rows (i+1)).entry:ℚ)/den)
    {x : ProfilePoint} (hx : ‖x-path (rows 0) 0‖≤(((rows 0).entry:ℚ)/den:ℚ))
    {n : ℕ} (hn : n≤201) :
    ∃ u : ℝ → ProfilePoint, u (clock 0)=x ∧ solvesOn (fun _ => actual) u (clock 0) (clock n) ∧
      ∀ i<n, ∀ t ∈ Icc (clock i) (clock (i+1)),
        ‖u t-path (rows i) ((t-clock i)*(rows i).invStep)‖≤(rQ (rows i):ℝ) := by
  induction n with
  | zero =>
    refine ⟨fun _ => x,rfl,?_,by simp⟩
    intro t ht; rw [Icc_self]; exact HasFDerivWithinAt.singleton
  | succ n ih =>
    obtain ⟨u,init,ode,tube⟩ := ih (by omega)
    have hentry : ‖u (clock n)-path (rows n) 0‖≤(((rows n).entry:ℚ)/den:ℚ) := by
      cases n with
      | zero => rwa [init]
      | succ k =>
        have b := tube k (by omega) _ (right_mem_Icc.mpr (clock_mono (Nat.le_succ k)))
        rw [width k (by omega),(join k (by omega)).1,(join k (by omega)).2] at b
        simpa only [Rat.cast_div,Rat.cast_intCast] using b
    obtain ⟨v,v₀,odev,tv⟩ := row_physical_step (pass n (by omega)) (width n (by omega)) hentry
    obtain ⟨w,h,wl,wr⟩ := joinExactSegments (clock_mono (Nat.zero_le n))
      (clock_mono (Nat.le_succ n)) ode odev v₀
    refine ⟨w,(wl (left_mem_Icc.mpr (clock_mono (Nat.zero_le n)))).trans init,h,?_⟩
    intro i hi t ht
    rcases (Nat.le_of_lt_succ hi).lt_or_eq with lt|rfl
    · rw [wl ⟨(clock_mono (Nat.zero_le i)).trans ht.1,ht.2.trans (clock_mono (by omega))⟩]
      exact tube _ lt _ ht
    · rw [wr ht]; exact tv t ht

private theorem early {i : ℕ} (hi : i<200) :
    (row i).invStep=200 ∧ 628015/1000000 < 1+lower (row i) (row i).x ∧ joins (row i) (row (i+1))=true := by
  have h := (Bool.and_eq_true_iff.mp (table_checked (i := i) (by omega))).2
  simp only [okAt,if_pos hi,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨h.1.1,h.1.2,h.2⟩

private theorem last : (row 200).invStep=500 ∧ lastGeometry (row 200)=true := by
  have h := (Bool.and_eq_true_iff.mp (table_checked (i := 200) (by decide))).2
  simpa only [show ¬200<200 by decide,if_false,Bool.and_eq_true,decide_eq_true_eq] using h

private theorem widths {i : ℕ} (hi : i<201) :
    (clock (i+1)-clock i)*((row i).invStep:ℝ)=1 := by
  by_cases h : i<200
  · rw [(early h).1]; simp [clock,show i+1≤200 by omega,show i≤200 by omega]; ring
  · have e : i=200 := by omega
    rw [e,last.1]; norm_num [clock]

private theorem joints {i : ℕ} (hi : i<200) :
    path (row i) 1=path (row (i+1)) 0 ∧ (rQ (row i):ℝ)=((row (i+1)).entry:ℚ)/den := by
  obtain ⟨a,b,c,e⟩ := of_decide_eq_true (early hi).2.2
  constructor
  · funext k
    unfold path
    rw [val_one,val_zero]
    fin_cases k <;> simp [pol,Matrix.cons_val_two,Matrix.cons_val_three,a,b,c]
  · unfold rQ; push_cast; rw [e]

def selectedCenter : CutoffPoint := ![-8789200/10^15,2327831/10^15]
def selectedBox : Set CutoffPoint := closedBall selectedCenter (1/10^24)
def input (c : CutoffPoint) : ProfilePoint := ![c 0,c 1,reverseColdFlux,0]

theorem selected_interior : selectedCenter ∈ interior selectedBox :=
  ball_subset_interior_closedBall (mem_ball_self (by norm_num))

theorem selected_subset : selectedBox ⊆ reverseColdBox := by
  intro c hc
  have h := dist_triangle c selectedCenter reverseColdCenter
  have off : dist selectedCenter reverseColdCenter ≤ (1/10^10:ℝ) := by
    apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤1/10^10)).mpr
    intro k; fin_cases k <;> norm_num [selectedCenter,reverseColdCenter,Real.dist_eq,abs_of_nonneg]
  change dist c selectedCenter≤1/10^24 at hc
  change dist c reverseColdCenter≤2/10^10
  linarith only [h,off,hc]

private theorem initial {c : CutoffPoint} (hc : c ∈ selectedBox) :
    ‖input c-path (row 0) 0‖ ≤ (((row 0).entry:ℚ)/den:ℚ) := by
  have vals : (row 0).x.headD 0= -8789200*10^21 ∧ (row 0).y.headD 0=2327831*10^21 ∧
      (row 0).j.headD 0=37*10^25 ∧ (row 0).entry=10^12 := by decide +kernel
  have p₀ : path (row 0) 0=input selectedCenter := by
    funext i; fin_cases i
    · change val (row 0).x 0/den = -8789200/10^15
      rw [val_zero,vals.1]; norm_num [den]
    · change val (row 0).y 0/den = 2327831/10^15
      rw [val_zero,vals.2.1]; norm_num [den]
    · change val (row 0).j 0/den = reverseColdFlux
      rw [val_zero,vals.2.2.1]; norm_num [den,reverseColdFlux]
    · change val [] 0/den=0; simp [val]
  rw [p₀,vals.2.2.2]
  have b (k : Fin 2) := (dist_le_pi_dist c selectedCenter k).trans (show dist c selectedCenter≤1/10^24 from hc)
  apply (pi_norm_le_iff_of_nonneg (by norm_num [den])).2
  intro k
  fin_cases k
  · convert b 0 using 1; norm_num [den]
  · convert b 1 using 1; norm_num [den]
  · norm_num [input,den,Matrix.cons_val_two]
  · norm_num [input,den,Matrix.cons_val_three]

theorem mesh_from_label {c : CutoffPoint} (hc : c ∈ selectedBox) :
    ∃ u : ℝ → ProfilePoint, u 0=input c ∧ solvesOn (fun _ => actual) u 0 (501/500) ∧
      ∀ i<201, ∀ t ∈ Icc (clock i) (clock (i+1)),
        ‖u t-path (row i) ((t-clock i)*(row i).invStep)‖≤(rQ (row i):ℝ) := by
  obtain ⟨u,a,b,g⟩ := mesh_run row (fun i hi => (Bool.and_eq_true_iff.mp (table_checked hi)).1)
    (fun _ hi => widths hi) (fun _ hi => joints hi) (initial hc) (n := 201) le_rfl
  exact ⟨u,by simpa [clock] using a,by norm_num [clock] at b ⊢; exact b,g⟩

private theorem coordinate_band {d : Row} {s : ℝ} (hs : s ∈ Icc 0 1) {u : ProfilePoint}
    (hu : ‖u-path d s‖≤(rQ d:ℝ)) (k : Fin 4) :
    (lower d (pol d k):ℝ)≤u k ∧ u k≤(upper d (pol d k):ℝ) := by
  have v := abs_le.mp (val_tail (pol d k) hs)
  have h := abs_le.mp ((norm_le_pi_norm (u-path d s) k).trans hu)
  change -((rQ d:ℝ))≤u k-val (pol d k) s/den ∧ u k-val (pol d k) s/den≤(rQ d:ℝ) at h
  norm_num [lower,upper,rQ,den,List.headD] at h v ⊢
  constructor <;> linarith only [h.1,h.2,v.1,v.2]

private theorem last_box {s : ℝ} (hs : s ∈ Icc 0 1) {u : ProfilePoint}
    (hu : ‖u-path (row 200) s‖≤(rQ (row 200):ℝ)) : phaseBox (chart u) := by
  let d := row 200
  obtain ⟨a,b,c,e,f,g,j,k,_⟩ := of_decide_eq_true last.2
  have tr {x y : ℚ} (h : x≤y) : (x:ℝ)≤y := Rat.cast_le.mpr h
  have a' := tr a; have b' := tr b; have c' := tr c; have e' := tr e
  have f' := tr f; have g' := tr g; have j' := tr j; have k' := tr k
  push_cast at a' b' c' e' f' g' j' k'
  have X : (lower d d.x:ℝ)≤u 0 ∧ u 0≤(upper d d.x:ℝ) := coordinate_band hs hu 0
  have Y : (lower d d.y:ℝ)≤u 1 ∧ u 1≤(upper d d.y:ℝ) := coordinate_band hs hu 1
  have J : (lower d d.j:ℝ)≤u 2 ∧ u 2≤(upper d d.j:ℝ) := coordinate_band hs hu 2
  have Z := abs_le.mp ((norm_le_pi_norm (u-path d s) 3).trans hu)
  change -(rQ d:ℝ)≤u 3-val [] s/den ∧ u 3-val [] s/den≤(rQ d:ℝ) at Z
  simp [val] at Z
  dsimp only [d] at X Y J Z
  unfold phaseBox
  change (_≤1+u 0 ∧ 1+u 0≤_) ∧ (_≤freshEnergy+u 1 ∧ freshEnergy+u 1≤_) ∧
    (_≤1+u 3/10-u 2 ∧ 1+u 3/10-u 2≤_) ∧ (_≤u 2 ∧ u 2≤_)
  unfold freshEnergy
  exact ⟨⟨by linarith only [a',X.1],by linarith only [b',X.2]⟩,
    ⟨by linarith only [c',Y.1],by linarith only [e',Y.2]⟩,
    ⟨by linarith only [f',Z.1,J.2],by linarith only [g',Z.2,J.1]⟩,
    ⟨j'.trans J.1,J.2.trans k'⟩⟩

private theorem cover {n : ℕ} {t : ℝ} (hn : 0<n) (ht : t ∈ Icc (clock 0) (clock n)) :
    ∃ i<n, t ∈ Icc (clock i) (clock (i+1)) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : clock n≤t
    · exact ⟨n,by omega,h,ht.2⟩
    · have p : 0<n := Nat.pos_of_ne_zero (fun eqn => h (eqn ▸ ht.1))
      obtain ⟨i,hi,hh⟩ := ih p ⟨ht.1,(not_le.mp h).le⟩
      exact ⟨i,by omega,hh⟩

set_option maxRecDepth 8000 in
set_option maxHeartbeats 6000000 in
private theorem chart_bounds_table : ∀ i : Fin 201, ∀ k : Fin 4,
    -(2/5:ℚ) ≤ lower (row i.val) (pol (row i.val) k) ∧
    upper (row i.val) (pol (row i.val) k) ≤ 2/5 := by decide +kernel

/-- One common compact convex set for the entire physical shooting family. -/
theorem bounded_physical_segment {c : CutoffPoint} (hc : c ∈ selectedBox) :
    ∃ w : ℝ → ProfilePoint, w 0=coldSlice reverseColdFlux c ∧
      solvesOn (fun _ => profileField leftParam) w (-(501/500)) 0 ∧
      (∀ t ∈ Icc (-1:ℝ) 0, marker<w t 0) ∧ w (-(501/500)) 0<marker ∧
      (∀ t ∈ Icc (-(501/500):ℝ) (-1), phaseBox (w t)) ∧
      ∀ t ∈ Icc (-(501/500):ℝ) 0, w t ∈ closedBall freshPoint (1/2) := by
  obtain ⟨u,init,ode,tube⟩ := mesh_from_label hc
  let f (t : ℝ) := chart (u (-t))
  have arg {i : ℕ} (hi : i<201) {t : ℝ} (ht : t ∈ Icc (clock i) (clock (i+1))) :
      (t-clock i)*(row i).invStep ∈ Icc (0:ℝ) 1 :=
    ⟨mul_nonneg (sub_nonneg.mpr ht.1) (Nat.cast_nonneg _),
      (widths hi) ▸ mul_le_mul_of_nonneg_right (sub_le_sub_right ht.2 _) (Nat.cast_nonneg _)⟩
  have mid t (ht : t ∈ Icc (0:ℝ) 1) : marker<chart (u t) 0 := by
    obtain ⟨i,hi,part⟩ := cover (n := 200) (by decide) (by norm_num [clock]; exact ht)
    have b := coordinate_band (arg (lt_trans hi (by decide)) part) (tube i (by omega) t part) 0
    have m := Rat.cast_lt (K := ℝ) |>.mpr (early hi).2.1
    push_cast at m
    change _<1+u t 0
    change (lower (row i) (row i).x:ℝ)≤u t 0 ∧ _ at b
    linarith only [m,b.1,marker_bounds.2]
  have box t (ht : t ∈ Icc (1:ℝ) (501/500)) : phaseBox (chart (u t)) := by
    have part : t ∈ Icc (clock 200) (clock (200+1)) := by norm_num [clock]; exact ht
    exact last_box (arg (by decide) part) (tube 200 (by decide) t part)
  have vol t (ht : t ∈ Icc (0:ℝ) (501/500)) : 0<1+u t 0 := by
    by_cases h : t≤1
    · have m := mid t ⟨ht.1,h⟩; change marker<1+u t 0 at m
      linarith only [marker_bounds.1,m]
    · have m := (box t ⟨(not_le.mp h).le,ht.2⟩).1.1
      change 62/100≤1+u t 0 at m; linarith only [m]
  refine ⟨f,?_,?_,?_,?_,?_,?_⟩
  · simp only [f,neg_zero,init]
    symm; apply (cold_slice_eq_iff ..).2
    refine ⟨rfl,rfl,?_,rfl⟩
    change 1+0/10-reverseColdFlux+reverseColdFlux=1; ring
  · intro t ht
    have maps : MapsTo (fun t : ℝ => -t) (Icc (-(501/500)) 0) (Icc 0 (501/500)) :=
      fun t h => ⟨neg_nonneg.mpr h.2,neg_le.mp (by simpa using h.1)⟩
    have d := (chart_deriv (ode _ (maps ht)) (vol _ (maps ht))).scomp t (hasDerivAt_neg t).hasDerivWithinAt maps
    simpa [f,Function.comp_def] using d
  · intro t ht; exact mid _ ⟨by linarith only [ht.2],by linarith only [ht.1]⟩
  · have part : (501/500:ℝ) ∈ Icc (clock 200) (clock (200+1)) := by norm_num [clock]
    have b := tube 200 (by decide) _ part
    have pos : ((501/500:ℝ)-clock 200)*((row 200).invStep:ℝ)=1 := by rw [last.1]; norm_num [clock]
    rw [pos] at b
    have X := (abs_le.mp ((norm_le_pi_norm (u (501/500)-path (row 200) 1) 0).trans b)).2
    change u (501/500) 0-val (row 200).x 1/den ≤ (rQ (row 200):ℝ) at X
    rw [val_one] at X
    have h := Rat.cast_lt (K := ℝ) |>.mpr (of_decide_eq_true last.2).2.2.2.2.2.2.2.2
    push_cast at h
    simp only [f,neg_neg]
    change 1+u (501/500) 0<marker
    norm_num [rQ,den,Function.comp_def] at X h
    linarith only [X,h,marker_bounds.1]
  · intro t ht; exact box _ ⟨by linarith only [ht.2],by linarith only [ht.1]⟩
  · intro t ht
    have ht' : -t ∈ Icc (clock 0) (clock 201) := by
      norm_num [clock]; exact ⟨ht.2,neg_le.mp ht.1⟩
    obtain ⟨i,hi,part⟩ := cover (by decide : 0<201) ht'
    have b (k : Fin 4) : -(2/5:ℝ)≤u (-t) k ∧ u (-t) k≤2/5 := by
      have j := coordinate_band (arg hi part) (tube i hi _ part) k
      have q := chart_bounds_table ⟨i,hi⟩ k
      have lo := Rat.cast_le (K := ℝ) |>.mpr q.1
      have hi' := Rat.cast_le (K := ℝ) |>.mpr q.2
      push_cast at lo hi'
      exact ⟨lo.trans j.1,j.2.trans hi'⟩
    apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤1/2)).2
    intro k
    fin_cases k <;> simp [f,chart,freshPoint,Real.dist_eq,Matrix.cons_val_two,Matrix.cons_val_three] <;>
      apply abs_le.mpr <;> constructor <;> linarith only [(b 0).1,(b 0).2,(b 1).1,(b 1).2,
        (b 2).1,(b 2).2,(b 3).1,(b 3).2]

theorem physical_segment {c : CutoffPoint} (hc : c ∈ selectedBox) :
    ∃ w : ℝ → ProfilePoint, w 0=coldSlice reverseColdFlux c ∧
      solvesOn (fun _ => profileField leftParam) w (-(501/500)) 0 ∧
      (∀ t ∈ Icc (-1:ℝ) 0, marker<w t 0) ∧ w (-(501/500)) 0<marker ∧
      ∀ t ∈ Icc (-(501/500):ℝ) (-1), phaseBox (w t) := by
  obtain ⟨w,i,o,a,b,p,_⟩ := bounded_physical_segment hc
  exact ⟨w,i,o,a,b,p⟩

private theorem same_from_anchor {a l : ℝ} (ha : 0<a) {u v : ℝ → ProfilePoint}
    (U : solvesOn (fun _ => profileField a) u l 0) (V : solvesOn (fun _ => profileField a) v l 0)
    (posU : ∀ t ∈ Icc l 0, marker≤u t 0) (posV : ∀ t ∈ Icc l 0, marker≤v t 0)
    (anchor : u 0=v 0) : EqOn u v (Icc l 0) := by
  have cu : ContinuousOn u (Icc l 0) := fun t ht => (U t ht).continuousWithinAt
  have cv : ContinuousOn v (Icc l 0) := fun t ht => (V t ht).continuousWithinAt
  obtain ⟨A,hA⟩ := isCompact_Icc.exists_bound_of_continuousOn cu
  obtain ⟨B,hB⟩ := isCompact_Icc.exists_bound_of_continuousOn cv
  let D := closedBall (0:ProfilePoint) (max A B) ∩ {x : ProfilePoint | marker≤x 0}
  have cmp : IsCompact D := (isCompact_closedBall ..).inter_right (isClosed_le continuous_const (continuous_apply 0))
  have cvx : Convex ℝ D := (convex_closedBall ..).inter
    (convex_halfSpace_ge (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0).isLinear marker)
  have sm x (hx : x ∈ D) : ContDiffAt ℝ ∞ (profileField a) x :=
    ig_profile_smooth ha (lt_of_lt_of_le (lt_of_lt_of_le (by norm_num) marker_bounds.1) hx.2)
  have cf : ContinuousOn (fderiv ℝ (profileField a)) D := fun y hy =>
    ((sm y hy).fderiv_right (m := 0) (by norm_num)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := cmp.exists_bound_of_continuousOn cf
  have lip := cvx.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun y hy => ((sm y hy).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt)
    (fun y hy => (NNReal.coe_le_coe).mp ((hK y hy).trans (Real.le_coe_toNNReal _)))
  exact ODE_solution_unique_of_mem_Icc_left (v := fun _ => profileField a) (s := fun _ => D)
    (fun _ _ => lip) cu (fun t ht => (U t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun t ht => ⟨by simpa using (hA t (Ioc_subset_Icc_self ht)).trans (le_max_left A B),posU t (Ioc_subset_Icc_self ht)⟩)
    cv (fun t ht => (V t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun t ht => ⟨by simpa using (hB t (Ioc_subset_Icc_self ht)).trans (le_max_right A B),posV t (Ioc_subset_Icc_self ht)⟩) anchor

/-- A fixed-label physical half-line with the first phase hit in backward
time, extending any previously certified cold orbit with the given label. -/
theorem phase_extension {c : CutoffPoint} (hc : c ∈ selectedBox) {w W : ℝ → ProfilePoint}
    (old : ReverseColdCertificate leftParam c w) (ext : ColdMeshExtension leftParam c w W) :
    ∃ V : ℝ → ProfilePoint, ∃ s ∈ Ioo (-(501/500):ℝ) (-1),
      EqOn V W (Ici (-(1/10:ℝ))) ∧
      (∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt V (profileField leftParam (V t)) (Ici (-(501/500))) t) ∧
      V s 0=marker ∧ (∀ t ∈ Icc (-(501/500):ℝ) (-1), phaseBox (V t)) ∧
      (∀ t ∈ Icc (-(501/500):ℝ) 0, V t 0=marker → t=s) ∧
      3≤profileField leftParam (V s) 0 ∧ profileField leftParam (V s) 0≤4 ∧
      (∃ τ ∈ Ioo (-79/100:ℝ) (-7/10), V τ 1=ignitionTemp ∧ profileField leftParam (V τ) 1<0 ∧
        ∀ t ∈ Ioc τ (-(1/10:ℝ)), V t 1 < ignitionTemp) ∧
      (∀ t ∈ Icc (s+1) 0, V t 1 < ignitionTemp ∧ V t 2+V t 3=1) ∧
      tailEnergy (freshCoordinates (V (s+1)))≤(1/2000:ℝ)^2 := by
  obtain ⟨u,init,ode,above,below,box⟩ := physical_segment hc
  let l : ℝ := -(501/500)
  let k : ℝ := -(1/10)
  have sub : Icc k 0 ⊆ Icc l 0 := Icc_subset_Icc_left (by norm_num [k,l])
  have ord : l≤k := by norm_num [l,k]
  have oldvol t (ht : t ∈ Icc k 0) : marker≤W t 0 := by
    have bound : ‖freshCoordinates (W t)‖≤2/10^7 := by
      by_cases h : -reverseColdTime≤t
      · rw [ext.1 (show t ∈ Ici (-reverseColdTime) from h)]
        exact (old.2.2.1 t ⟨h,ht.2⟩).1.trans (by norm_num)
      · have b := ext.2.2.1 (-t) ⟨by linarith only [not_le.mp h],by dsimp [k] at ht; linarith only [ht.1]⟩
        simpa only [neg_neg] using b.1
    have h := (norm_le_pi_norm (freshCoordinates (W t)) 0).trans bound
    change |W t 0-1|≤_ at h
    linarith only [(abs_le.mp h).1,marker_bounds.2]
  have U t (ht : t ∈ Icc k 0) := (ode t (sub ht)).mono sub
  have wo : solvesOn (fun _ => profileField leftParam) W k 0 :=
    fun t ht => (ext.2.1 t ht.1).mono (fun _ h => h.1)
  have eq0 : u 0=W 0 := by
    rw [ext.1 (show (0:ℝ) ∈ Ici (-reverseColdTime) by norm_num [reverseColdTime])]
    exact init.trans old.1.1.symm
  have eqn := same_from_anchor (by norm_num [leftParam]) U wo
    (fun t ht => (above t ⟨(by norm_num [k] : -1≤k).trans ht.1,ht.2⟩).le) oldvol eq0
  let V (t : ℝ) := if t<k then u t else W t
  have right : EqOn V W (Ici k) := fun _ ht => if_neg (not_lt.mpr ht)
  have left : EqOn V u (Icc l 0) := by
    intro t ht
    by_cases h : t<k
    · exact if_pos h
    · exact (if_neg h).trans (eqn ⟨not_lt.mp h,ht.2⟩).symm
  have deriv {S : Set ℝ} (cl : IsClosed S) {z : ℝ → ProfilePoint} (eqv : EqOn V z S)
      (d : ∀ t ∈ S, HasDerivWithinAt z (profileField leftParam (z t)) S t) (t : ℝ) :
      HasDerivWithinAt V (profileField leftParam (V t)) S t := by
    by_cases ht : t ∈ S
    · rw [eqv ht]; exact (d t ht).congr_of_mem (fun _ h => eqv h) ht
    · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [cl.closure_eq])
  have Vode t (_ : t ∈ Ici l) : HasDerivWithinAt V (profileField leftParam (V t)) (Ici l) t := by
    rw [← Icc_union_Ici_eq_Ici ord]
    have sub' : Icc l k ⊆ Icc l 0 := Icc_subset_Icc_right (by norm_num [k])
    exact (deriv isClosed_Icc (left.mono sub') (fun t ht => (ode t (sub' ht)).mono sub') t).union
      (deriv isClosed_Ici right ext.2.1 t)
  have anchorBox : Icc l (-1) ⊆ Icc l 0 := Icc_subset_Icc_right (by norm_num)
  have VB t (ht : t ∈ Icc l (-1)) : phaseBox (V t) := left (anchorBox ht) ▸ box t ht
  have vo : solvesOn (fun _ => profileField leftParam) V l (-1) :=
    fun t ht => (Vode t ht.1).mono (fun _ h => h.1)
  have order : l≤ -1 := by norm_num [l]
  have lowerV : V l 0<marker := by rw [left (left_mem_Icc.mpr (by norm_num [l]))]; exact below
  have upperV : marker<V (-1) 0 := by
    rw [left ⟨order,by norm_num⟩]; exact above _ ⟨le_rfl,by norm_num⟩
  have cont : ContinuousOn (fun t => V t 0) (Icc l (-1)) :=
    fun t ht => ((hasDerivWithinAt_pi.mp (vo t ht)) 0).continuousWithinAt
  obtain ⟨s,hs,hit⟩ := intermediate_value_Icc order cont (show marker ∈ Icc (V l 0) (V (-1) 0) from ⟨lowerV.le,upperV.le⟩)
  change V s 0=marker at hit
  have strict : s ∈ Ioo l (-1) := ⟨lt_of_le_of_ne hs.1 (by rintro rfl; linarith only [lowerV,hit]),
    lt_of_le_of_ne hs.2 (by rintro rfl; linarith only [upperV,hit])⟩
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have slope := phase_box_field ha (VB s hs)
  have cut := ig_cutoff_window old ext right (s := s) ⟨(by norm_num [l] : -11/10≤l).trans hs.1,hs.2⟩
  obtain ⟨τ,hτ,L,hL,P,past,psol,ign,down,cold,_,vol⟩ := ig_physical_extension
    (by norm_num [leftParam]) (selected_subset hc) ext
  have pre : Icc τ 0 ⊆ Icc l 0 := Icc_subset_Icc_left (by dsimp [l]; linarith only [hτ.1])
  have orderτ : τ≤0 := by linarith only [hτ.2]
  have pv t (ht : t ∈ Icc τ 0) : marker≤P t 0 := by
    by_cases h : t≤k
    · exact (vol t ⟨ht.1,h⟩).1.le
    · rw [past (show t ∈ Ici k from (not_le.mp h).le)]
      exact oldvol t ⟨(not_le.mp h).le,ht.2⟩
  have eqP := same_from_anchor (by norm_num [leftParam])
    (fun t (ht : t ∈ Icc τ 0) => (ode t (pre ht)).mono pre)
    (fun t (ht : t ∈ Icc τ 0) => (psol t (hL.le.trans ht.1)).mono (fun _ h => hL.le.trans h.1))
    (fun t ht => (above t ⟨(by linarith only [hτ.1] : -1≤τ).trans ht.1,ht.2⟩).le) pv
    (eq0.trans (past (show (0:ℝ) ∈ Ici k by norm_num [k])).symm)
  have sameP : EqOn V P (Icc τ 0) := (left.mono pre).trans eqP
  have atτ := sameP (left_mem_Icc.mpr orderτ)
  refine ⟨V,s,strict,right,Vode,hit,VB,?_,slope.1,slope.2.1,
    ⟨τ,hτ,by rwa [atτ],by rwa [atτ],?_⟩,cut⟩
  swap
  · intro t ht; rw [sameP ⟨ht.1.le,ht.2.trans (by norm_num)⟩]; exact cold t ht
  intro t ht h
  by_cases b : t≤ -1
  · have mem : t ∈ Icc l (-1) := ⟨ht.1,b⟩
    rcases le_total t s with ts|st
    · have m := (marker_secant ha vo VB mem hs ts).1
      rw [h,hit] at m; linarith only [m,ts]
    · have m := (marker_secant ha vo VB hs mem st).1
      rw [h,hit] at m; linarith only [m,st]
  · rw [left ht] at h
    exact ((above t ⟨(not_le.mp b).le,ht.2⟩).ne' h).elim

theorem label_phase {c : CutoffPoint} (hc : c ∈ selectedBox) :
    ∃ V : ℝ → ProfilePoint, ∃ s ∈ Ioo (-(501/500):ℝ) (-1),
      V 0=coldSlice reverseColdFlux c ∧ ColdRun leftParam (reverseColdInput c) V ∧
      (∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt V (profileField leftParam (V t)) (Ici (-(501/500))) t) ∧
      V s 0=marker ∧ phaseBox (V s) ∧
      (∀ t ∈ Ici (-(501/500):ℝ), V t 0=marker → t=s) ∧
      3≤profileField leftParam (V s) 0 ∧ profileField leftParam (V s) 0≤4 ∧
      (∃ τ ∈ Ioo (-79/100:ℝ) (-7/10), V τ 1=ignitionTemp ∧ profileField leftParam (V τ) 1<0 ∧
        ∀ t ∈ Ioc τ (-(1/10:ℝ)), V t 1 < ignitionTemp) ∧
      (∀ t ∈ Icc (s+1) 0, V t 1 < ignitionTemp ∧ V t 2+V t 3=1) ∧
      tailEnergy (freshCoordinates (V (s+1)))≤(1/2000:ℝ)^2 := by
  have inc := selected_subset hc
  obtain ⟨w,old⟩ := reverse_cold_certificate leftParam inc
  obtain ⟨W,ext⟩ := cold_mesh_extend_profile inc old
  obtain ⟨V,s,hs,same,ode,hit,box,unique,lo,hi,cut⟩ := phase_extension hc old ext
  have eqv : EqOn V w (Ici 0) := fun t ht =>
    (same (show t ∈ Ici (-(1/10:ℝ)) from (by norm_num : -(1/10:ℝ)≤0).trans ht)).trans
      (ext.1 (show t ∈ Ici (-reverseColdTime) from (by norm_num [reverseColdTime] : -reverseColdTime≤0).trans ht))
  have anchor := (eqv (mem_Ici.mpr le_rfl)).trans old.1.1
  have tail : ColdRun leftParam (reverseColdInput c) V := by
    refine ⟨anchor,?_⟩
    intro t ht
    have prev := old.1.2 t ht
    rw [eqv ht]
    exact ⟨prev.1.congr_of_mem (fun _ h => eqv h) ht,prev.2⟩
  refine ⟨V,s,hs,anchor,tail,ode,hit,box _ ⟨hs.1.le,hs.2.le⟩,?_,lo,hi,cut⟩
  intro t ht hmark
  by_cases h : t≤0
  · exact unique t ⟨ht,h⟩ hmark
  have pos := (not_le.mp h).le
  have co (i : Fin 3) : (reverseColdInput c i)^2≤(1/10^8:ℝ)^2 := by
    apply sq_le_sq.mpr
    rw [abs_of_nonneg (by norm_num : (0:ℝ)≤1/10^8)]
    exact (norm_le_pi_norm (reverseColdInput c) i).trans (reverse_input_small inc)
  have energy : tailEnergy (reverseColdInput c)≤(1/2000:ℝ)^2 := by
    unfold tailEnergy; linarith only [co 0,co 1,co 2]
  have size := Real.sqrt_le_sqrt energy
  rw [Real.sqrt_sq (by norm_num : (0:ℝ)≤1/2000)] at size
  have decay := (tail.2 t pos).2.2.2.trans
    ((mul_le_of_le_one_right (Real.sqrt_nonneg _) (Real.exp_le_one_iff.mpr (by linarith only [pos]))).trans size)
  have sep := (dist_le_pi_dist (V t) freshPoint 0).trans decay
  change |V t 0-1|≤1/2000 at sep
  linarith only [(abs_le.mp sep).1,hmark,marker_bounds.2]

end HopfSpec.PhaseTube
