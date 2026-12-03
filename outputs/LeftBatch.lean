import LeftPlaneChart
import HopfSpec.NodePropagation

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

private theorem one_mem : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩

/-- Uniform lower bound for the forward variational flow, including interior times. -/
theorem forward_variation_lower (d : FirstJoinData) {x : ProfilePoint} (hx : ‖x‖≤2/10^13)
    {t : ℝ} (ht : t∈unitSegment) (h : ProfilePoint) :
    ‖h‖≤30000000*‖fderiv ℝ (d.forward t) x h‖ := by
  obtain ⟨V,h0,reg,ode⟩ := d.advance.variation x hx
  let clock (s : ℝ) := t*(1-s)
  have mem (s : ℝ) (hs : s∈unitSegment) : clock s∈unitSegment :=
    ⟨mul_nonneg ht.1 (sub_nonneg.mpr hs.2),
      (mul_le_of_le_one_right ht.1 (by linarith only [hs.1] : 1-s≤1)).trans ht.2⟩
  have hd (s : ℝ) (hs : s∈unitSegment) := (ode h _ (mem s hs)).scomp s
    ((((hasDerivAt_id s).const_sub 1).const_mul t).hasDerivWithinAt (s:=unitSegment)) mem
  have bd := (baseField_derivatives_on (r:=1/10000) (by norm_num) le_rfl).1
  have est := unit_defect (K:=17) (ε:=0) (by norm_num) le_rfl hd (by
    intro s hs
    change ‖(t*(-1)) • (fderiv ℝ baseField (d.forward (clock s) x) (V (clock s) h))‖≤_
    rw [norm_smul,Real.norm_eq_abs,mul_neg_one,abs_neg,abs_of_nonneg ht.1,add_zero]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans
      (((fderiv ℝ baseField _).le_opNorm _).trans (mul_le_mul_of_nonneg_right
        (bd _ (small_node_path d.advance hx (mem s hs))).2 (norm_nonneg _)))) one_mem
  simpa [clock,Function.comp_def,h0,(reg t ht).1.fderiv] using
    est.trans (mul_le_mul_of_nonneg_right exp17_bound (by positivity))

def batchNode (d : FirstJoinData) (seed : CutoffPoint → ProfilePoint) :
    ℕ → CutoffPoint → ProfilePoint
  | 0 => seed
  | n+1 => fun p => d.forward 1 (batchNode d seed n p)

def batchSlice (d : FirstJoinData) (seed : CutoffPoint → ProfilePoint)
    (n : ℕ) (s : ℝ) (p : CutoffPoint) := d.forward s (batchNode d seed n p)

def batchClock (n : ℕ) : ℝ := -168+n

private def budget (n : ℕ) : ℝ := 2/10^27*2000000^n

private theorem fits {n : ℕ} (hn : n<3) : budget n≤2/10^13 := by
  interval_cases n <;> norm_num [budget]

private theorem growth (d : FirstJoinData) {x : ProfilePoint} (hx : ‖x‖≤2/10^13)
    {s : ℝ} (hs : s∈unitSegment) : ‖d.forward s x‖≤2000000*‖x‖ := by
  have z : d.forward s 0=0 := by simpa using d.advance.growth 0 (by norm_num) s hs
  simpa only [z,sub_zero] using arc_forward_lip d hx (by norm_num : ‖(0:ProfilePoint)‖≤2/10^13) hs

private theorem seed_size {w q : ProfilePoint} (hw : dist (burntPoint+w) (burntPoint+q)≤1/10^27)
    (hq : ‖q‖≤9/10^30) : ‖w‖≤budget 0 := by
  rw [dist_add_left,dist_eq_norm] at hw
  have h := norm_add_le (w-q) q
  rw [sub_add_cancel] at h; unfold budget; norm_num; linarith only [hw,h,hq]

private theorem node_bounds (d : FirstJoinData) {seed : CutoffPoint → ProfilePoint} {p : CutoffPoint}
    (small : ‖seed p‖≤budget 0) (n : ℕ) (hn : n≤3) : ‖batchNode d seed n p‖≤budget n := by
  induction n with
  | zero => exact small
  | succ n ih =>
    have prev := ih (by omega)
    exact (growth d (prev.trans (fits (by omega))) one_mem).trans
      ((mul_le_mul_of_nonneg_left prev (by norm_num : (0:ℝ)≤2000000)).trans_eq (by unfold budget; rw [pow_succ]; ring))

private theorem slice_deriv (d : FirstJoinData) {seed : CutoffPoint → ProfilePoint} {p : CutoffPoint}
    (small : ‖seed p‖≤budget 0) (reg : DifferentiableAt ℝ seed p)
    (lower : ∀ h, ‖h‖≤2*‖fderiv ℝ seed p (scaled h)‖)
    {n : ℕ} (hn : n<3) {s : ℝ} (hs : s∈unitSegment) :
    let g := batchSlice d seed n s
    DifferentiableAt ℝ g p ∧
    ∀ h, ‖h‖≤(2*30000000^(n+1):ℝ)*‖fderiv ℝ g p (scaled h)‖ := by
  have step {g : CutoffPoint → ProfilePoint} {K t : ℝ} (hk : 0≤K)
      (dg : DifferentiableAt ℝ g p) (hx : ‖g p‖≤2/10^13) (ht : t∈unitSegment)
      (lb : ∀ h, ‖h‖≤K*‖fderiv ℝ g p (scaled h)‖) :
      DifferentiableAt ℝ (fun q => d.forward t (g q)) p ∧
      ∀ h, ‖h‖≤(K*30000000)*‖fderiv ℝ (fun q => d.forward t (g q)) p (scaled h)‖ := by
    have D := (node_flow_derivative d.advance hx ht).comp p dg.hasFDerivAt
    refine ⟨D.differentiableAt,fun h => ?_⟩
    rw [show (fun q => d.forward t (g q))=d.forward t ∘ g from rfl,D.fderiv]
    exact (lb h).trans ((mul_le_mul_of_nonneg_left (forward_variation_lower d hx ht _) hk).trans_eq (mul_assoc _ _ _).symm)
  have nodes (m : ℕ) (hm : m≤3) : DifferentiableAt ℝ (batchNode d seed m) p ∧
      ∀ h, ‖h‖≤(2*30000000^m:ℝ)*‖fderiv ℝ (batchNode d seed m) p (scaled h)‖ := by
    induction m with
    | zero => simpa [batchNode] using And.intro reg lower
    | succ m ih =>
      obtain ⟨dm,lm⟩ := ih (by omega)
      simpa only [batchNode,pow_succ,←mul_assoc] using step (by positivity) dm
        ((node_bounds d small m (by omega)).trans (fits (by omega))) one_mem lm
  obtain ⟨dm,lm⟩ := nodes n (by omega)
  simpa only [batchSlice,pow_succ,←mul_assoc] using step (by positivity) dm
    ((node_bounds d small n (by omega)).trans (fits hn)) hs lm

private theorem plane_of_lower {L : CutoffPoint →L[ℝ] ProfilePoint} {K : ℝ}
    (lb : ∀ h, ‖h‖≤K*‖L (scaled h)‖) : PlaneChart L := by
  apply maximal_minor_chart
  intro x y hxy
  let h : CutoffPoint := ![(x-y) 0,(x-y) 1/10^6]
  have eqn : scaled h=x-y := by
    funext i
    fin_cases i <;> simp [scaled,h]
    ring
  have g := lb h
  rw [eqn,map_sub,hxy,sub_self,norm_zero,mul_zero,norm_le_zero_iff] at g
  have z : scaled h=0 := by rw [g]; funext i; fin_cases i <;> simp [scaled]
  exact sub_eq_zero.mp (eqn.symm.trans z)

private theorem append_unit {w : ℝ → ProfilePoint} {c : ℝ}
    (ode : ∀ t≤c, HasDerivWithinAt w (profileField leftParam (w t)) (Iic c) t)
    {x : ProfilePoint} (head : w c=burntPoint+x) (d : FirstJoinData) (hx : ‖x‖≤2/10^13) :
    ∃ v : ℝ → ProfilePoint, (∀ t≤c+1, HasDerivWithinAt v (profileField leftParam (v t)) (Iic (c+1)) t) ∧
      EqOn v w (Iic c) ∧ ∀ s∈unitSegment, v (c+s)=burntPoint+d.forward s x := by
  let a t := burntPoint+d.forward (t-c) x
  let v t := if t≤c then w t else a t
  have l : EqOn v w (Iic c) := fun t ht => if_pos ht
  have r : EqOn v a (Icc c (c+1)) := by
    intro t ht
    rcases ht.1.eq_or_lt with e | e
    · subst t; simp [v,a,head,d.advance.initial]
    · exact if_neg (not_le.mpr e)
  have right (t : ℝ) (ht : t∈Icc c (c+1)) : HasDerivWithinAt a (profileField leftParam (a t)) (Icc c (c+1)) t := by
    have m : MapsTo (fun s : ℝ => s-c) (Icc c (c+1)) unitSegment :=
      fun s h => ⟨sub_nonneg.mpr h.1,by change s-c≤1; linarith only [h.2]⟩
    have der := (d.advance.trajectory x hx _ (m ht)).scomp t ((hasDerivAt_id t).sub_const c).hasDerivWithinAt m
    simpa [a,Function.comp_def,baseField] using der.const_add burntPoint
  have piece {u : ℝ → ProfilePoint} {S : Set ℝ} (closed : IsClosed S)
      (sol : ∀ t∈S, HasDerivWithinAt u (profileField leftParam (u t)) S t)
      (eqn : EqOn v u S) (t : ℝ) : HasDerivWithinAt v (profileField leftParam (v t)) S t := by
    by_cases ht : t∈S
    · rw [eqn ht]; exact (sol t ht).congr_of_mem (fun _ h => eqn h) ht
    · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [closed.closure_eq])
  refine ⟨v,?_,l,?_⟩
  · intro t _
    have cover : Iic c ∪ Icc c (c+1)=Iic (c+1) := by
      ext s; simp only [mem_union,mem_Iic,mem_Icc]; constructor <;> intro h
      · rcases h with h|h; linarith; exact h.2
      · rcases le_total s c with k|k; exact Or.inl k; exact Or.inr ⟨k,h⟩
    rw [←cover]; exact (piece isClosed_Iic ode l t).union (piece isClosed_Icc right r t)
  · intro s hs
    simpa [a] using r (show c+s∈Icc c (c+1) from ⟨by linarith only [hs.1],by linarith only [hs.2]⟩)

#print axioms forward_variation_lower
private theorem batch_path (d : FirstJoinData) {seed : CutoffPoint → ProfilePoint} {p : CutoffPoint}
    (small : ‖seed p‖≤budget 0) {w : ℝ → ProfilePoint}
    (start : w (-168)=burntPoint+seed p)
    (tail : ∀ t≤-168, HasDerivWithinAt w (profileField leftParam (w t)) (Iic (-168)) t)
    (m : ℕ) (hm : m≤3) : ∃ W : ℝ → ProfilePoint,
      (∀ t≤batchClock m, HasDerivWithinAt W (profileField leftParam (W t)) (Iic (batchClock m)) t) ∧
      EqOn W w (Iic (-168)) ∧ W (batchClock m)=burntPoint+batchNode d seed m p ∧
      ∀ n<m, ∀ s∈unitSegment, W (batchClock n+s)=burntPoint+batchSlice d seed n s p := by
  induction m with
  | zero =>
    exact ⟨w,by simpa [batchClock] using tail,fun _ _ => rfl,by simpa [batchClock,batchNode] using start,
      fun n hn => (Nat.not_lt_zero n hn).elim⟩
  | succ m ih =>
    obtain ⟨W,ode,eqn,head,rows⟩ := ih (by omega)
    obtain ⟨v,sol,old,row⟩ := append_unit ode head d ((node_bounds d small m (by omega)).trans (fits (by omega)))
    have clock : batchClock (m+1)=batchClock m+1 := by simp [batchClock,Nat.cast_succ]; ring
    refine ⟨v,by rwa [clock],?_,?_,?_⟩
    · intro t ht
      have bound : t≤batchClock m := (show t≤-168 from ht).trans (le_add_of_nonneg_right (Nat.cast_nonneg m))
      exact (old bound).trans (eqn ht)
    · rw [clock]; exact row 1 one_mem
    · intro n hn s hs
      rcases (Nat.lt_succ_iff.mp hn).lt_or_eq with h|rfl
      · have le : (n:ℝ)+1≤m := by exact_mod_cast h
        have bound : batchClock n+s≤batchClock m := by unfold batchClock; linarith only [le,hs.2]
        exact (old bound).trans (rows n h s hs)
      · exact row s hs

/-- The same left half-line and all three forward arcs for every archived label,
with its true differential and a bounded basis on every intermediate slice. -/
theorem archived_left_batch : ∃ b X d, Frame b X ∧
    ∀ p∈labelBox b archive, ∃ W : ℝ → ProfilePoint,
      (∀ t≤-165, HasDerivWithinAt W (profileField leftParam (W t)) (Iic (-165)) t) ∧
      (∀ L≥0, dist (W (-168-L)) burntPoint≤200*‖p‖*Real.exp (-L/2000)) ∧
      ∀ n<3, ∀ s∈unitSegment,
        let g := batchSlice d (trace b X) n s
        W (batchClock n+s)=burntPoint+g p ∧ ‖g p‖≤2/10^27*2000000^(n+1) ∧
        HasFDerivAt g (fderiv ℝ g p) p ∧
        (∀ h, ‖h‖≤(2*30000000^(n+1):ℝ)*‖fderiv ℝ g p (scaled h)‖) ∧
        PlaneChart (fderiv ℝ g p) := by
  obtain ⟨b,X,fr,_,sec⟩ := archived_left_sections
  obtain ⟨d⟩ := base_first_join_data
  refine ⟨b,X,d,fr,?_⟩
  intro p hp
  obtain ⟨w,start,near,ode,dec,df,tan⟩ := sec p hp
  rw [start] at near
  have aq : ‖archive‖≤9/10^30 := by
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤9/10^30)).2
    intro i
    have H := Rat.cast_le (K:=ℝ) |>.mpr (cut_data.2.2 i)
    push_cast at H; exact H
  have small := seed_size near aq
  obtain ⟨W,sol,eqn,_,rows⟩ := batch_path (seed:=trace b X) d small start ode 3 le_rfl
  refine ⟨W,by norm_num [batchClock] at sol; exact sol,?_,?_⟩
  · intro L hL
    rw [eqn (show -168-L∈Iic (-168:ℝ) from sub_le_self _ hL)]; exact dec L hL
  · intro n hn s hs
    have prev := node_bounds (seed:=trace b X) d small n (by omega)
    obtain ⟨reg,lb⟩ := slice_deriv (seed:=trace b X) d small df.differentiableAt (fun h => (tan h).1) hn hs
    refine ⟨rows n hn s hs,?_,reg.hasFDerivAt,lb,plane_of_lower lb⟩
    exact (growth d (prev.trans (fits hn)) hs).trans
      ((mul_le_mul_of_nonneg_left prev (by norm_num : (0:ℝ)≤2000000)).trans_eq (by unfold budget; rw [pow_succ]; ring))

#print axioms archived_left_batch
end HopfSpec.LeftFrame
