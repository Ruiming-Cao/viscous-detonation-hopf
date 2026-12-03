import Round2qFlow
import QuadraticPicardBox

noncomputable section
open Set Metric
open scoped Topology NNReal
namespace HopfSpec.VolumeFlow
open private clip clip_mem clip_eq clip_lip in QuadraticPicardBox.exists_solution

private theorem barrier {f df : ℝ → ℝ} {H b : ℝ} (_hH : 0≤H)
    (hd : ∀ s∈Icc 0 H, HasDerivWithinAt f (df s) (Icc 0 H) s)
    (initial : f 0≤b) (sgn : ∀ s∈Ioo 0 H, b<f s → df s≤0) :
    ∀ t∈Icc 0 H, f t≤b := by
  intro t ht
  by_contra! bad
  let K := {s∈Icc 0 t | f s≤b}
  have sub : Icc 0 t ⊆ Icc 0 H := Icc_subset_Icc_right ht.2
  have cf : ContinuousOn f (Icc 0 t) := fun s hs =>
    ((hd s (sub hs)).mono sub).continuousWithinAt
  have cl : IsClosed K := isClosed_Icc.isClosed_le cf continuousOn_const
  have ck : IsCompact K := isCompact_Icc.of_isClosed_subset cl (fun _ hx => hx.1)
  have h0 : (0:ℝ)∈K := ⟨left_mem_Icc.mpr ht.1,initial⟩
  obtain ⟨a,ha,largest⟩ := ck.exists_isMaxOn ⟨_,h0⟩ continuousOn_id
  have atlt : a<t := lt_of_le_of_ne ha.1.2 (fun e => not_le_of_gt bad (e ▸ ha.2))
  have st : Icc a t ⊆ Icc 0 H := Icc_subset_Icc ha.1.1 ht.2
  obtain ⟨s,hs,hslope⟩ := exists_hasDerivAt_eq_slope f df atlt
    (fun x hx => ((hd x (st hx)).mono st).continuousWithinAt)
    (fun x hx => (hd x (st (Ioo_subset_Icc_self hx))).hasDerivAt
      (Icc_mem_nhds (ha.1.1.trans_lt hx.1) (hx.2.trans_le ht.2)))
  have hfs : b<f s := lt_of_not_ge (fun hs' => not_le_of_gt hs.1
    (largest (show s∈K from ⟨⟨ha.1.1.trans hs.1.le,hs.2.le⟩,hs'⟩)))
  exact not_lt_of_ge (sgn s ⟨ha.1.1.trans_lt hs.1,hs.2.trans_le ht.2⟩ hfs)
    (hslope.symm ▸ div_pos (sub_pos.mpr (ha.2.trans_lt bad)) (sub_pos.mpr atlt))

/-- Either two inward faces or one bounded coordinate displacement suffice per coordinate. -/
theorem invariant_box {d : ℕ} {lo hi x : Fin d → ℝ} {F : (Fin d → ℝ) → Fin d → ℝ}
    {H : ℝ} {L : ℝ≥0} (hH : 0≤H) (xm : x∈Icc lo hi)
    (lip : LipschitzOnWith L F (Icc lo hi))
    (control : ∀ i, ((∀ y∈Icc lo hi, y i=lo i → 0≤F y i) ∧
      (∀ y∈Icc lo hi, y i=hi i → F y i≤0)) ∨
      (∀ y∈Icc lo hi, ∀ t∈Icc 0 H, x i+t*F y i∈Icc (lo i) (hi i))) :
    ∃ u : ℝ → Fin d → ℝ, u 0=x ∧ solvesOn (fun _ => F) u 0 H ∧
      ∀ t∈Icc 0 H, u t∈Icc lo hi := by
  let G y := F (clip lo hi y)
  have lh := le_trans xm.1 xm.2
  have cm := clip_mem lh
  have gl : LipschitzWith L G := by
    apply LipschitzWith.of_dist_le_mul
    intro a b
    exact (lip.dist_le_mul _ (cm a) _ (cm b)).trans (mul_le_mul_of_nonneg_left
      (by simpa using (clip_lip lo hi).dist_le_mul a b) L.coe_nonneg)
  obtain ⟨C,hC⟩ := isCompact_Icc.exists_bound_of_continuousOn lip.continuousOn
  have posC := (norm_nonneg _).trans (hC x xm)
  have p : IsPicardLindelof (fun _ => G) 0 0 H x L (C*H) C := {
    ht₀ := ⟨le_rfl,hH⟩, hR := mul_nonneg posC hH, lipschitz := fun _ _ => gl.lipschitzOnWith
    cont := fun _ _ => continuousOn_const, norm_le := fun _ _ y _ => hC _ (cm y)
    C_mul_le_R := by simp [max_eq_left hH] }
  obtain ⟨u,ini,sol⟩ := p.exists_forall_hasDerivWithinAt_Icc_eq
  have coord (i : Fin d) s (hs : s∈Icc 0 H) := (hasDerivWithinAt_pi.mp (sol s hs)) i
  have inside t (ht : t∈Icc 0 H) : u t∈Icc lo hi := by
    have both (i : Fin d) : u t i∈Icc (lo i) (hi i) := by
      rcases control i with ⟨low,high⟩|speed
      · constructor
        · have e := barrier (f:=fun a => -u a i) hH (fun a ha => (coord i a ha).neg)
              (b := -lo i) (by simpa [ini] using xm.1 i) (fun s _ h => by
                apply neg_nonpos.mpr
                apply low _ (cm _)
                dsimp [clip]
                exact max_eq_left ((min_le_right _ _).trans (neg_lt_neg_iff.mp h).le)) t ht
          exact neg_le_neg_iff.mp e
        · apply barrier hH (coord i) (by simpa [ini] using xm.2 i) _ t ht
          intro s _ h
          apply high _ (cm _)
          dsimp [clip]
          rw [min_eq_left h.le,max_eq_right (lh i)]
      · rcases eq_or_lt_of_le ht.1 with eqn|htpos
        · simpa [←eqn,ini] using (show x i∈Icc (lo i) (hi i) from ⟨xm.1 i,xm.2 i⟩)
        have sub : Icc 0 t ⊆ Icc 0 H := Icc_subset_Icc_right ht.2
        obtain ⟨s,_,eqn⟩ := exists_hasDerivAt_eq_slope (fun a => u a i) (fun a => G (u a) i)
          htpos (fun a ha => ((coord i a (sub ha)).mono sub).continuousWithinAt)
          (fun a ha => (coord i a (sub (Ioo_subset_Icc_self ha))).hasDerivAt
            (Icc_mem_nhds ha.1 (ha.2.trans_le ht.2)))
        change G (u s) i = (u t i-u 0 i)/(t-0) at eqn
        rw [sub_zero,ini,eq_div_iff htpos.ne'] at eqn
        have e : x i+t*G (u s) i=u t i := by linarith only [eqn]
        rw [←e]
        exact speed _ (cm _) t ht
    exact ⟨fun i => (both i).1,fun i => (both i).2⟩
  exact ⟨u,ini,fun t ht => by simpa only [G,clip_eq (inside t ht)] using sol t ht,inside⟩

#print axioms invariant_box
end HopfSpec.VolumeFlow
