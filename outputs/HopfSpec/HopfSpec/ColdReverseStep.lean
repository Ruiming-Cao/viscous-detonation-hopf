import HopfSpec.ColdReverseTaylor

noncomputable section
open Set Metric
namespace HopfSpec

private theorem linear_mono : Monotone (fun b => reverseColdLinear b) := by
  intro b d h i
  change reverseColdLinear b i ≤ reverseColdLinear d i
  rw [reverse_linear_apply,reverse_linear_apply]
  fin_cases i
  · exact add_le_add (mul_le_mul_of_nonneg_left (h 0) (by norm_num))
      (mul_le_mul_of_nonneg_left (h 1) (by norm_num))
  · exact add_le_add (mul_le_mul_of_nonneg_left (h 0) (by norm_num))
      (mul_le_mul_of_nonneg_left (h 1) (by norm_num))
  · exact mul_le_mul_of_nonneg_left (h 2) (by norm_num)

private theorem coeff_mono (n : ℕ) : Monotone (fun b => reverseCoeff b n) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih =>
    intro x y h i
    exact mul_le_mul_of_nonneg_left ((linear_mono (ih h)) i) (by positivity)

theorem reverse_polynomial_mono {s : ℝ} (hs : 0 ≤ s) (n : ℕ) :
    Monotone (fun b => reversePolynomial b n s) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih =>
    intro x y h i
    exact add_le_add ((ih h) i) (mul_le_mul_of_nonneg_left (coeff_mono (n+1) h i) (pow_nonneg hs _))

private theorem flux_floor {b : TailCoord} (hj : 0 ≤ b 2) {s : ℝ} (hs : 0 ≤ s) (n : ℕ) :
    b 2 ≤ reversePolynomial b n s 2 := by
  have pos (k : ℕ) : 0 ≤ reverseCoeff b k 2 := by
    induction k with
    | zero => exact hj
    | succ k ih =>
      simp only [reverseCoeff,reverse_linear_apply,Pi.smul_apply,smul_eq_mul,Matrix.cons_val_two,
        Matrix.cons_val_one,Matrix.cons_val_zero]
      change 0 ≤ ((k:ℝ)+1)⁻¹*(20*reverseCoeff b k 2)
      exact mul_nonneg (by positivity) (mul_nonneg (by norm_num) ih)
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact ih.trans (le_add_of_nonneg_right (mul_nonneg (pow_nonneg hs _) (pos _)))

/-- Closed box for the exact endpoint, in the chart coordinates (v-1,e-e₊,j). -/
def ReverseEndBox (b : TailCoord) : Prop :=
  b 0 ∈ Icc (-10864/10^12:ℝ) (-10356/10^12) ∧ b 1 ∈ Icc (2537/10^12:ℝ) (3028/10^12) ∧
  b 2 ∈ Icc (451917/10^15:ℝ) (451921/10^15)

private def cornerLo : TailCoord := ![-90/10^10,21/10^10,reverseColdFlux]
private def cornerHi : TailCoord := ![-86/10^10,25/10^10,reverseColdFlux]

private theorem last_coord (x y z : ℝ) : (![x,y,z] : TailCoord) 2=z := rfl

set_option maxHeartbeats 1500000 in
private theorem corner_margins :
    let L := reversePolynomial cornerLo 6 reverseColdTime
    let H := reversePolynomial cornerHi 6 reverseColdTime
    let ε : ℝ := 12/10^16;
    -10864/10^12+ε ≤ L 0 ∧ H 0 ≤ -10356/10^12-ε ∧
    2537/10^12+ε ≤ L 1 ∧ H 1 ≤ 3028/10^12-ε ∧
    451917/10^15+ε ≤ L 2 ∧ H 2 ≤ 451921/10^15-ε := by
  norm_num [reversePolynomial,reverseCoeff,reverse_linear_apply,reverseColdTime,cornerLo,cornerHi,reverseColdFlux,last_coord]

theorem reverse_endpoint_box {c : CutoffPoint} (hc : c ∈ reverseColdBox) {b : TailCoord}
    (err : ‖b-reversePolynomial (reverseColdInput c) 6 reverseColdTime‖ ≤ 12/10^16) :
    ReverseEndBox b := by
  obtain ⟨x,y⟩ := reverse_box_bounds hc
  have lower : cornerLo ≤ reverseColdInput c := by
    intro i; fin_cases i
    · exact x.1
    · exact y.1
    · exact le_rfl
  have upper : reverseColdInput c ≤ cornerHi := by
    intro i; fin_cases i
    · exact x.2
    · exact y.2
    · exact le_rfl
  have mono := reverse_polynomial_mono (by norm_num [reverseColdTime] : 0 ≤ reverseColdTime) 6
  let L := reversePolynomial cornerLo 6 reverseColdTime
  let H := reversePolynomial cornerHi 6 reverseColdTime
  let p := reversePolynomial (reverseColdInput c) 6 reverseColdTime
  have bounds (i : Fin 3) : L i-12/10^16 ≤ b i ∧ b i ≤ H i+12/10^16 := by
    have e : |b i-p i| ≤ 12/10^16 := (norm_le_pi_norm (b-p) i).trans err
    have lo : L i ≤ p i := mono lower i
    have hi : p i ≤ H i := mono upper i
    rw [abs_le] at e
    exact ⟨by linarith only [e.1,lo],by linarith only [e.2,hi]⟩
  obtain ⟨v₁,v₂,e₁,e₂,j₁,j₂⟩ := corner_margins
  change _ ≤ L 0 at v₁
  change H 0 ≤ _ at v₂
  change _ ≤ L 1 at e₁
  change H 1 ≤ _ at e₂
  change _ ≤ L 2 at j₁
  change H 2 ≤ _ at j₂
  exact ⟨⟨by linarith only [(bounds 0).1,v₁],by linarith only [(bounds 0).2,v₂]⟩,
    ⟨by linarith only [(bounds 1).1,e₁],by linarith only [(bounds 1).2,e₂]⟩,
    ⟨by linarith only [(bounds 2).1,j₁],by linarith only [(bounds 2).2,j₂]⟩⟩

theorem reverse_chart_dist_le (b d : TailCoord) : dist (freshChart b) (freshChart d) ≤ dist b d := by
  rw [dist_pi_le_iff dist_nonneg]
  intro i
  fin_cases i
  · simpa [freshChart,Real.dist_eq] using dist_le_pi_dist b d 0
  · simpa [freshChart,Real.dist_eq] using dist_le_pi_dist b d 1
  · change dist (1-b 2) (1-d 2) ≤ _
    simpa only [Real.dist_eq,sub_sub_sub_cancel_left,abs_sub_comm (d 2) (b 2)] using (show dist (b 2) (d 2) ≤ dist b d from dist_le_pi_dist b d 2)
  · exact dist_le_pi_dist b d 2

/-- Negative physical time is backward distance from the anchored section. -/
private theorem lift_reverse {a : ℝ} {u : ℝ → TailCoord}
    (ode : solvesOn (fun _ x => -coldField x) u 0 reverseColdTime)
    (tube : ∀ t ∈ Icc 0 reverseColdTime, ‖u t‖ ≤ 2/10^8) :
    solvesOn (fun _ => profileField a) (fun t => freshChart (u (-t))) (-reverseColdTime) 0 := by
  have maps : MapsTo (fun t : ℝ => -t) (Icc (-reverseColdTime) 0) (Icc 0 reverseColdTime) :=
    fun t ht => ⟨neg_nonneg.mpr ht.2,neg_le.mp ht.1⟩
  intro t ht
  have d := (ode (-t) (maps ht)).scomp t (hasDerivAt_neg t).hasDerivWithinAt maps
  have du : HasDerivWithinAt (fun s => u (-s)) (coldField (u (-t))) (Icc (-reverseColdTime) 0) t := by
    simpa only [Function.comp_def,neg_smul,one_smul,neg_neg] using d
  have co (i : Fin 3) : |u (-t) i| ≤ 2/10^8 := (norm_le_pi_norm _ i).trans (tube _ (maps ht))
  have hv : 0 < 1+u (-t) 0 := by linarith only [(abs_le.mp (co 0)).1]
  have he : freshEnergy+u (-t) 1 ≤ ignitionTemp := by unfold freshEnergy ignitionTemp; linarith only [(abs_le.mp (co 1)).2]
  change HasDerivWithinAt (fun s => freshChart (u (-s))) (profileField a (freshChart (u (-t)))) _ t
  rw [freshChart_field a hv he]
  apply hasDerivWithinAt_pi.mpr
  have h := hasDerivWithinAt_pi.mp du
  intro i; fin_cases i
  · exact (h 0).const_add 1
  · exact (h 1).const_add freshEnergy
  · exact (h 2).const_sub 1
  · exact h 2

/-- A single physical solution on the enlarged cold half-line. -/
def ReverseColdCertificate (a : ℝ) (c : CutoffPoint) (w : ℝ → ProfilePoint) : Prop :=
  ColdRun a (reverseColdInput c) w ∧
  (∀ t ∈ Ici (-reverseColdTime), HasDerivWithinAt w (profileField a (w t)) (Ici (-reverseColdTime)) t) ∧
  (∀ t ∈ Icc (-reverseColdTime) 0, ‖freshCoordinates (w t)‖ ≤ 2/10^8 ∧
    w t 2+w t 3=1 ∧ w t 1 ≤ ignitionTemp ∧ 0 < w t 3 ∧
    dist (w t) (freshChart (reversePolynomial (reverseColdInput c) 6 (-t))) ≤ 12/10^16) ∧
  ReverseEndBox (freshCoordinates (w (-reverseColdTime)))

theorem reverse_cold_certificate (a : ℝ) {c : CutoffPoint} (hc : c ∈ reverseColdBox) :
    ∃ w : ℝ → ProfilePoint, ReverseColdCertificate a c w := by
  let b := reverseColdInput c
  let h := reverseColdTime
  have hpos : 0 < h := by norm_num [h,reverseColdTime]
  have hb : ‖b‖ ≤ 1/10^8 := reverse_input_small hc
  obtain ⟨u,start,sol,tube⟩ := reverse_cold_run hb
  have approx := reverse_taylor_enclosure hb start sol tube
  let l t := freshChart (u (-t))
  have ode : solvesOn (fun _ => profileField a) l (-h) 0 := lift_reverse sol tube
  have energy : tailEnergy b ≤ (1/2000:ℝ)^2 := by
    have co (i : Fin 3) : (b i)^2 ≤ (1/10^8:ℝ)^2 :=
      sq_le_sq.mpr (by rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 1/10^8)]; exact (norm_le_pi_norm b i).trans hb)
    unfold tailEnergy; linarith only [co 0,co 1,co 2]
  obtain ⟨r,r0,tail⟩ := fresh_stable_tail a energy
  let w t := if t < 0 then l t else r t
  have wl : EqOn w l (Icc (-h) 0) := by
    intro t ht
    rcases ht.2.lt_or_eq with lt | eqn
    · exact if_pos lt
    · subst t; simp [w,l,start,r0]
  have wr : EqOn w r (Ici 0) := fun t ht => if_neg (not_lt.mpr ht)
  have run : ColdRun a b w := by
    refine ⟨(wr left_mem_Ici).trans r0,?_⟩
    intro t ht
    have v := tail t ht
    rw [wr ht]
    exact ⟨v.1.congr_of_mem (fun _ hs => wr hs) ht,v.2⟩
  have der {S : Set ℝ} (closed : IsClosed S) {f : ℝ → ProfilePoint}
      (d : ∀ t ∈ S, HasDerivWithinAt f (profileField a (f t)) S t)
      (eqn : EqOn w f S) (t : ℝ) : HasDerivWithinAt w (profileField a (w t)) S t := by
    by_cases ht : t ∈ S
    · rw [eqn ht]; exact (d t ht).congr_of_mem (fun _ hx => eqn hx) ht
    · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [closed.closure_eq])
  refine ⟨w,run,?_,?_,?_⟩
  · intro t _
    rw [← Icc_union_Ici_eq_Ici (neg_nonpos.mpr hpos.le)]
    exact (der isClosed_Icc ode wl t).union (der isClosed_Ici (fun x hx => (tail x hx).1) wr t)
  · intro t ht
    have ht' : -t ∈ Icc 0 h := ⟨neg_nonneg.mpr ht.2,neg_le.mp ht.1⟩
    rw [wl ht]
    change ‖freshCoordinates (freshChart (u (-t)))‖ ≤ _ ∧ _
    rw [freshCoordinates_leftInverse]
    have ey : |u (-t) 1| ≤ 2/10^8 := (norm_le_pi_norm _ 1).trans (tube _ ht')
    have j : |u (-t) 2-reversePolynomial b 6 (-t) 2| ≤ 12/10^16 :=
      (norm_le_pi_norm (u (-t)-reversePolynomial b 6 (-t)) 2).trans (approx _ ht')
    have floor := flux_floor (b := b) (by change (0:ℝ) ≤ 37/10^11; norm_num) ht'.1 6
    have j0 : b 2=37/10^11 := rfl
    refine ⟨tube _ ht',(chart_range _).mp ⟨_,rfl⟩,?_,?_,?_⟩
    · change freshEnergy+u (-t) 1 ≤ ignitionTemp
      unfold freshEnergy ignitionTemp
      linarith only [(abs_le.mp ey).2]
    · change 0 < u (-t) 2
      linarith only [(abs_le.mp j).1,floor,j0]
    · exact (reverse_chart_dist_le ..).trans (by rw [dist_eq_norm]; exact approx _ ht')
  · have he : -h ∈ Icc (-h) 0 := ⟨le_rfl,neg_nonpos.mpr hpos.le⟩
    rw [wl he]
    change ReverseEndBox (freshCoordinates (freshChart (u (- -h))))
    rw [neg_neg,freshCoordinates_leftInverse]
    exact reverse_endpoint_box hc (approx _ ⟨hpos.le,le_rfl⟩)

theorem cold_first_reverse_family (a : ℝ) :
    ∃ B : reverseColdBox → ℝ → ProfilePoint, ∀ c, ReverseColdCertificate a c.val (B c) :=
  Classical.axiomOfChoice (fun c : reverseColdBox => reverse_cold_certificate a c.property)


private theorem polynomial_flux_eq {b d : TailCoord} (eqn : b 2=d 2) (s : ℝ) (n : ℕ) :
    reversePolynomial b n s 2=reversePolynomial d n s 2 := by
  have coeff (k : ℕ) : reverseCoeff b k 2=reverseCoeff d k 2 := by
    induction k with
    | zero => exact eqn
    | succ k ih =>
      change ((k:ℝ)+1)⁻¹*(20*reverseCoeff b k 2)=((k:ℝ)+1)⁻¹*(20*reverseCoeff d k 2)
      rw [ih]
  induction n with
  | zero => exact eqn
  | succ n ih =>
    change reversePolynomial b n s 2 + s^(n+1)*reverseCoeff b (n+1) 2 =
      reversePolynomial d n s 2 + s^(n+1)*reverseCoeff d (n+1) 2
    rw [ih,coeff]

/-- Every level in the stated band is crossed exactly once on the whole first step.
Its crossing time in the physical clock lies in a common, smaller open interval. -/
theorem reverse_flux_crossing {a : ℝ} {c : CutoffPoint} {w : ℝ → ProfilePoint}
    (cert : ReverseColdCertificate a c w) {j : ℝ} (hj : j ∈ Icc (374/10^12:ℝ) (376/10^12)) :
    ∃ s ∈ Ioo (-81/10^5:ℝ) (-53/10^5), w s 3=j ∧
      ∀ t ∈ Icc (-reverseColdTime) 0, w t 3=j → t=s := by
  let D := Icc (-reverseColdTime) (0:ℝ)
  have vol {t} (ht : t ∈ D) : 0 < w t 0 := by
    have v : |w t 0-1| ≤ 2/10^8 := (norm_le_pi_norm (freshCoordinates (w t)) 0).trans (cert.2.2.1 t ht).1
    linarith only [(abs_le.mp v).1]
  let slope t := -((w t 0)^2/diffusivity)*w t 3
  have hd (t) (ht : t ∈ D) : HasDerivWithinAt (fun x => w x 3) (slope t) D t := by
    have dv := hasDerivWithinAt_pi.mp ((cert.2.1 t ht.1).mono (show D ⊆ Ici (-reverseColdTime) from fun _ h => h.1)) 3
    rw [profileField_eq_components a (vol ht).ne'] at dv
    convert dv using 1
    change -(_^2/diffusivity)*_=rate a*ignition a (w t 1)*w t 2-_^2*_/diffusivity
    rw [ignition,if_neg (not_lt.mpr (cert.2.2.1 t ht).2.2.1)]
    ring
  have cont : ContinuousOn (fun x => w x 3) D := fun t ht => (hd t ht).continuousWithinAt
  have anti := strictAntiOn_of_hasDerivWithinAt_neg (show Convex ℝ D from convex_Icc ..) cont
    (fun t ht => (hd t (interior_subset ht)).mono interior_subset)
    (fun t ht => show slope t < 0 from mul_neg_of_neg_of_pos
      (neg_lt_zero.mpr (div_pos (sq_pos_of_pos (vol (interior_subset ht))) (by norm_num [diffusivity])))
      (cert.2.2.1 t (interior_subset ht)).2.2.2.1)
  let l : ℝ := -81/10^5
  let r : ℝ := -53/10^5
  have lr : l ≤ r := by norm_num [l,r]
  have cover : Icc l r ⊆ D := Icc_subset_Icc (by norm_num [l,reverseColdTime]) (by norm_num [r])
  have sample {t} (ht : t ∈ D) : |w t 3-reversePolynomial cornerLo 6 (-t) 2| ≤ 12/10^16 := by
    have h := (dist_le_pi_dist (w t) (freshChart (reversePolynomial (reverseColdInput c) 6 (-t))) 3).trans
      (cert.2.2.1 t ht).2.2.2.2
    change |w t 3-reversePolynomial (reverseColdInput c) 6 (-t) 2| ≤ _ at h
    rwa [polynomial_flux_eq (b := reverseColdInput c) (d := cornerLo) rfl] at h
  have margins : 376/10^12+12/10^16 < reversePolynomial cornerLo 6 (-l) 2 ∧
      reversePolynomial cornerLo 6 (-r) 2 < 374/10^12-12/10^16 := by
    norm_num [reversePolynomial,reverseCoeff,reverse_linear_apply,cornerLo,reverseColdFlux,l,r,last_coord]
  have leftErr : -(12/10^16:ℝ) ≤ w l 3-reversePolynomial cornerLo 6 (-l) 2 :=
    (abs_le.mp (sample (t := l) (cover (left_mem_Icc.mpr lr)))).1
  have rightErr : w r 3-reversePolynomial cornerLo 6 (-r) 2 ≤ 12/10^16 :=
    (abs_le.mp (sample (t := r) (cover (right_mem_Icc.mpr lr)))).2
  have left := hj.2.trans_lt ((lt_sub_iff_add_lt.mpr margins.1).trans_le
    (show reversePolynomial cornerLo 6 (-l) 2-12/10^16 ≤ w l 3 by linarith only [leftErr]))
  have right := (show w r 3 ≤ reversePolynomial cornerLo 6 (-r) 2+12/10^16 by linarith only [rightErr]).trans_lt
    ((lt_sub_iff_add_lt.mp margins.2).trans_le hj.1)
  obtain ⟨s,hs,hit⟩ := intermediate_value_Icc' lr (cont.mono cover) (show j ∈ Icc (w r 3) (w l 3) from ⟨right.le,left.le⟩)
  refine ⟨s,⟨hs.1.lt_of_ne ?_,hs.2.lt_of_ne ?_⟩,hit,?_⟩
  · intro eqn
    exact left.ne (hit.symm.trans (congrArg (fun t => w t 3) eqn.symm))
  · intro eqn
    exact right.ne ((congrArg (fun t => w t 3) eqn.symm).trans hit)
  · intro t ht he
    exact anti.injOn ht (cover hs) (he.trans hit.symm)

end HopfSpec
