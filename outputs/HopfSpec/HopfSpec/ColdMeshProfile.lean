import HopfSpec.ColdMeshBatch

noncomputable section
open Set Metric
namespace HopfSpec

private theorem chart_dist (b d : TailCoord) : dist (freshChart b) (freshChart d)=dist b d := by
  apply le_antisymm (reverse_chart_dist_le ..)
  apply (dist_pi_le_iff dist_nonneg).2
  intro i
  fin_cases i
  · simpa [freshChart,Real.dist_eq] using dist_le_pi_dist (freshChart b) (freshChart d) 0
  · simpa [freshChart,Real.dist_eq] using dist_le_pi_dist (freshChart b) (freshChart d) 1
  · exact dist_le_pi_dist (freshChart b) (freshChart d) 3

private theorem mesh_lift {a : ℝ} {u : ℝ → TailCoord} {lo hi : ℝ}
    (ode : solvesOn (fun _ x => -coldField x) u lo hi)
    (tube : ∀ s ∈ Icc lo hi, ‖u s‖ ≤ 2/10^7) :
    solvesOn (fun _ => profileField a) (fun t => freshChart (u (-t))) (-hi) (-lo) := by
  have maps : MapsTo (fun t : ℝ => -t) (Icc (-hi) (-lo)) (Icc lo hi) :=
    fun _ ht => ⟨le_neg_of_le_neg ht.2,neg_le.mp ht.1⟩
  intro t ht
  have d := (ode (-t) (maps ht)).scomp t (hasDerivAt_neg t).hasDerivWithinAt maps
  have du : HasDerivWithinAt (fun s => u (-s)) (coldField (u (-t))) (Icc (-hi) (-lo)) t := by
    simpa only [Function.comp_def,neg_smul,one_smul,neg_neg] using d
  have co (i : Fin 3) : |u (-t) i| ≤ 2/10^7 := (norm_le_pi_norm _ i).trans (tube _ (maps ht))
  have hv : 0 < 1+u (-t) 0 := by linarith only [(abs_le.mp (co 0)).1]
  have he : freshEnergy+u (-t) 1 ≤ ignitionTemp := by
    unfold freshEnergy ignitionTemp; linarith only [(abs_le.mp (co 1)).2]
  change HasDerivWithinAt _ (profileField a (freshChart (u (-t)))) _ t
  rw [freshChart_field a hv he]
  apply hasDerivWithinAt_pi.mpr
  have h := hasDerivWithinAt_pi.mp du
  intro i; fin_cases i
  · exact (h 0).const_add 1
  · exact (h 1).const_add freshEnergy
  · exact (h 2).const_sub 1
  · exact h 2

/-- The same half-line profile, extended from its actual 9k endpoint. -/
def ColdMeshExtension (a : ℝ) (c : CutoffPoint) (w W : ℝ → ProfilePoint) : Prop :=
  EqOn W w (Ici (-reverseColdTime)) ∧
  (∀ t ∈ Ici (-(1/10:ℝ)), HasDerivWithinAt W (profileField a (W t)) (Ici (-(1/10:ℝ))) t) ∧
  (∀ s ∈ Icc reverseColdTime (1/10), ‖freshCoordinates (W (-s))‖ ≤ 2/10^7 ∧
    W (-s) 2 + W (-s) 3 = 1 ∧ W (-s) 1 ≤ ignitionTemp) ∧
  (∀ i < 9, ∀ s ∈ Icc (coldMeshTime i) (coldMeshTime (i+1)),
    dist (W (-s)) (freshChart (coldMeshPath (coldMeshNode c i) (coldMeshTime i) s)) ≤
      (coldMeshRadius (i+1):ℝ)) ∧
  dist (W (-(1/10:ℝ))) (freshChart (coldMeshNode c 9)) ≤ 6/10^12

theorem cold_mesh_extend_profile {a : ℝ} {c : CutoffPoint} (hc : c ∈ reverseColdBox)
    {w : ℝ → ProfilePoint} (old : ReverseColdCertificate a c w) :
    ∃ W, ColdMeshExtension a c w W := by
  let h := reverseColdTime
  let H : ℝ := 1/10
  have order : h ≤ H := by norm_num [h,H,reverseColdTime]
  have head := old.2.2.1 (-h) ⟨le_rfl,by norm_num [h,reverseColdTime]⟩
  obtain ⟨x,hx⟩ := (chart_range _).mpr head.2.1
  have entry : dist x (coldMeshNode c 0) ≤ 12/10^16 := by
    rw [← chart_dist,hx]
    simpa [coldMeshNode,h] using head.2.2.2.2
  obtain ⟨u,start,ode,err⟩ := cold_mesh_batch hc entry
  have tube (s : ℝ) (hs : s ∈ Icc h H) : ‖u s‖ ≤ 2/10^7 := by
    obtain ⟨i,hi,hs'⟩ := cold_mesh_cover hs
    let p := coldMeshPath (coldMeshNode c i) (coldMeshTime i) s
    have tri := dist_triangle (u s) p 0
    rw [dist_zero_right,dist_zero_right] at tri
    have e : dist (u s) p ≤ 6/10^12 := (err i hi s hs').trans (cold_mesh_radius_bound (by omega))
    have pred : ‖p‖ ≤ (4/3)*(14/10^8) := cold_mesh_predictor_bound hc hi hs'
    linarith only [tri,e,pred]
  let l t := freshChart (u (-t))
  have sol : solvesOn (fun _ => profileField a) l (-H) (-h) := mesh_lift ode tube
  let W t := if t < -h then l t else w t
  have left : EqOn W l (Icc (-H) (-h)) := by
    intro t ht
    rcases ht.2.lt_or_eq with hlt | rfl
    · exact if_pos hlt
    · simp [W,l,h,start,hx]
  have right : EqOn W w (Ici (-h)) := fun t ht => if_neg (not_lt.mpr ht)
  have val {s : ℝ} (hs : s ∈ Icc h H) : W (-s)=freshChart (u s) := by
    simpa [l] using left (show -s ∈ Icc (-H) (-h) from ⟨neg_le_neg hs.2,neg_le_neg hs.1⟩)
  have der {S : Set ℝ} (cl : IsClosed S) {f : ℝ → ProfilePoint}
      (d : ∀ t ∈ S, HasDerivWithinAt f (profileField a (f t)) S t)
      (e : EqOn W f S) (t : ℝ) : HasDerivWithinAt W (profileField a (W t)) S t := by
    by_cases ht : t ∈ S
    · rw [e ht]; exact (d t ht).congr_of_mem (fun _ hs => e hs) ht
    · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [cl.closure_eq])
  refine ⟨W,right,?_,?_,?_,?_⟩
  · intro t _
    change HasDerivWithinAt W _ (Ici (-H)) t
    rw [← Icc_union_Ici_eq_Ici (neg_le_neg order)]
    exact (der isClosed_Icc sol left t).union (der isClosed_Ici old.2.1 right t)
  · intro s hs
    rw [val hs,freshCoordinates_leftInverse]
    have he := (norm_le_pi_norm (u s) 1).trans (tube s hs)
    refine ⟨tube _ hs,(chart_range _).mp ⟨_,rfl⟩,?_⟩
    change freshEnergy+u s 1 ≤ ignitionTemp
    unfold freshEnergy ignitionTemp
    linarith only [(abs_le.mp he).2]
  · intro i hi s hs
    have sub : s ∈ Icc h H := by
      have up : (i:ℝ) ≤ 8 := by exact_mod_cast (show i ≤ 8 by omega)
      unfold coldMeshTime at hs
      simp only [Nat.cast_add,Nat.cast_one] at hs
      change 1/100 ≤ s ∧ s ≤ 1/10
      exact ⟨by linarith only [hs.1,Nat.cast_nonneg (α := ℝ) i],by linarith only [hs.2,up]⟩
    rw [val sub,chart_dist]
    exact err i hi s hs
  · have last : H ∈ Icc (coldMeshTime 8) (coldMeshTime (8+1)) := by norm_num [H,coldMeshTime]
    have e := (err 8 (by decide) H last).trans (cold_mesh_radius_bound (by decide))
    rw [val (show H ∈ Icc h H from ⟨order,le_rfl⟩),chart_dist]
    have dt : H-coldMeshTime 8=reverseColdTime := by norm_num [H,coldMeshTime,reverseColdTime]
    simpa only [coldMeshPath,dt,coldMeshNode] using e

theorem cold_mesh_extended_family (a : ℝ) :
    ∃ w W : reverseColdBox → ℝ → ProfilePoint, ∀ c,
      ReverseColdCertificate a c.val (w c) ∧ ColdMeshExtension a c.val (w c) (W c) := by
  obtain ⟨w,hw⟩ := cold_first_reverse_family a
  choose W hW using fun c : reverseColdBox => cold_mesh_extend_profile c.property (hw c)
  exact ⟨w,W,fun c => ⟨hw c,hW c⟩⟩

/-! Exact rational boxes for the two extremal Taylor predictors. -/
private abbrev QVec := Fin 3 → ℚ
private def realVec (x : QVec) : TailCoord := fun i => (x i:ℝ)
private def qLin (x : QVec) : QVec :=
  ![(49377/2500)*x 0+4*x 1,(623/2500)*x 0+20*x 1,20*x 2]
private def qCoeff (x : QVec) : ℕ → QVec
  | 0 => x
  | n+1 => ((n:ℚ)+1)⁻¹ • qLin (qCoeff x n)
private def qPoly (x : QVec) : ℕ → QVec
  | 0 => x
  | n+1 => qPoly x n + (1/100:ℚ)^(n+1) • qCoeff x (n+1)

private theorem cast_lin (x : QVec) : realVec (qLin x)=reverseColdLinear (realVec x) := by
  rw [reverse_linear_apply]
  funext i
  fin_cases i <;> simp [realVec,qLin]
private theorem cast_coeff (x : QVec) (n : ℕ) :
    realVec (qCoeff x n)=reverseCoeff (realVec x) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [qCoeff,reverseCoeff,← ih,← cast_lin]
    funext i
    simp [realVec]
private theorem cast_poly (x : QVec) (n : ℕ) :
    realVec (qPoly x n)=reversePolynomial (realVec x) n reverseColdTime := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [qPoly,reversePolynomial,← ih,← cast_coeff]
    funext i
    simp [realVec,reverseColdTime]

private def qPoint (x e j : ℚ) : QVec := ![x/10^15,e/10^15,j/10^15]
private theorem qthird (x y z : ℚ) : (![x,y,z] : QVec) 2=z := rfl
private def lo : ℕ → QVec
  | 0 => qPoint (-9000000) 2100000 370000
  | 1 => qPoint (-10863341) 2537713 451919
  | 2 => qPoint (-13112321) 3066699 551975
  | 3 => qPoint (-15826719) 3705999 674183
  | 4 => qPoint (-19102810) 4478629 823448
  | 5 => qPoint (-23056775) 5412409 1005761
  | 6 => qPoint (-27828815) 6540967 1228439
  | 7 => qPoint (-33588111) 7904953 1500418
  | 8 => qPoint (-40538816) 9553504 1832614
  | 9 => qPoint (-48927276) 11546019 2238359
  | _ => qPoint (-59050747) 13954302 2733937

private def hiCorner : ℕ → QVec
  | 0 => qPoint (-8600000) 2500000 370000
  | 1 => qPoint (-10356452) 3027515 451920
  | 2 => qPoint (-12470814) 3666516 551977
  | 3 => qPoint (-15015822) 4440605 674187
  | 4 => qPoint (-18078947) 5378390 823454
  | 5 => qPoint (-21765370) 6514548 1005769
  | 6 => qPoint (-26201555) 7891117 1228450
  | 7 => qPoint (-31539536) 9559060 1500433
  | 8 => qPoint (-37962069) 11580164 1832634
  | 9 => qPoint (-45688813) 14029345 2238385
  | _ => qPoint (-54983750) 16997441 2733970

private theorem cast_order {x y : QVec} (h : x ≤ y) : realVec x ≤ realVec y :=
  fun i => Rat.cast_le.mpr (h i)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
private theorem corner_step (i : ℕ) (hi : i < 10) :
    lo (i+1) ≤ qPoly (lo i) 6 ∧ qPoly (hiCorner i) 6 ≤ hiCorner (i+1) := by
  interval_cases i <;> constructor <;> intro j <;> fin_cases j <;> decide +kernel

private theorem node_corners {c : CutoffPoint} (hc : c ∈ reverseColdBox) (i : ℕ) (hi : i < 10) :
    realVec (lo (i+1)) ≤ coldMeshNode c i ∧ coldMeshNode c i ≤ realVec (hiCorner (i+1)) := by
  have step {k : ℕ} (hk : k < 10) {b : TailCoord}
      (bounds : realVec (lo k) ≤ b ∧ b ≤ realVec (hiCorner k)) :
      realVec (lo (k+1)) ≤ reversePolynomial b 6 reverseColdTime ∧
        reversePolynomial b 6 reverseColdTime ≤ realVec (hiCorner (k+1)) := by
    obtain ⟨l,u⟩ := corner_step k hk
    have left := cast_order l
    have right := cast_order u
    rw [cast_poly] at left right
    have order := reverse_polynomial_mono (by norm_num [reverseColdTime] : 0 ≤ reverseColdTime) 6
    exact ⟨left.trans (order bounds.1),(order bounds.2).trans right⟩
  induction i with
  | zero =>
    apply step (k := 0) (by decide)
    obtain ⟨x,y⟩ := reverse_box_bounds hc
    rcases x with ⟨x₁,x₂⟩
    rcases y with ⟨y₁,y₂⟩
    constructor <;> intro j <;> fin_cases j <;>
      norm_num [lo,hiCorner,qPoint,realVec,reverseColdInput,reverseColdFlux,qthird] <;>
      linarith only [x₁,x₂,y₁,y₂]
  | succ i ih => exact step hi (ih (by omega))

/-- Rounded-out component intervals at physical coordinate -0.1, including the
nonlinear propagation error and all directed roundings of the two predictors. -/
theorem cold_mesh_endpoint_box {a : ℝ} {c : CutoffPoint} (hc : c ∈ reverseColdBox)
    {w W : ℝ → ProfilePoint} (ext : ColdMeshExtension a c w W) :
    let b := freshCoordinates (W (-(1/10:ℝ)))
    b 0 ∈ Icc (-59057/10^12:ℝ) (-54977/10^12) ∧
    b 1 ∈ Icc (13948/10^12:ℝ) (17004/10^12) ∧
    b 2 ∈ Icc (2727/10^12:ℝ) (2740/10^12) := by
  let b := freshCoordinates (W (-(1/10:ℝ)))
  let p := coldMeshNode c 9
  have e := ext.2.2.2.2
  have comp (i : Fin 3) : |b i-p i| ≤ 6/10^12 := by
    fin_cases i
    · have h := (dist_le_pi_dist _ _ 0).trans e
      change |W _ 0-(1+p 0)| ≤ _ at h
      change |(W _ 0-1)-p 0| ≤ _
      rwa [sub_add_eq_sub_sub] at h
    · have h := (dist_le_pi_dist _ _ 1).trans e
      change |W _ 1-(freshEnergy+p 1)| ≤ _ at h
      change |(W _ 1-freshEnergy)-p 1| ≤ _
      rwa [sub_add_eq_sub_sub] at h
    · exact (dist_le_pi_dist _ _ 3).trans e
  obtain ⟨low,high⟩ := node_corners hc 9 (by decide)
  have box (i : Fin 3) : (realVec (lo 10)) i-6/10^12 ≤ b i ∧
      b i ≤ (realVec (hiCorner 10)) i+6/10^12 := by
    have l : realVec (lo 10) i ≤ p i := low i
    have r : p i ≤ realVec (hiCorner 10) i := high i
    have v := abs_le.mp (comp i)
    exact ⟨by linarith only [l,v.1],by linarith only [r,v.2]⟩
  have x := box 0
  have y := box 1
  have j := box 2
  norm_num [realVec,lo,hiCorner,qPoint,qthird] at x y j
  change b 0 ∈ _ ∧ b 1 ∈ _ ∧ b 2 ∈ _
  exact ⟨⟨by linarith only [x.1],by linarith only [x.2]⟩,
    ⟨by linarith only [y.1],by linarith only [y.2]⟩,
    ⟨by linarith only [j.1],by linarith only [j.2]⟩⟩

end HopfSpec
