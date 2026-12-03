import Round2nSystem

noncomputable section
namespace HopfSpec.MixedReport
open LeftFrame FrozenMatching LeftArc.WeightedBatch

def injectLeft (v : CutoffPoint) : RowArray :=
  Pi.single 0 (v 0) + Pi.single 1 (v 1)

def jumpRowsOnly (H : SegmentEndpoints) (z : RowArray) (q : Row) : ℝ :=
  if h : 2 ≤ q.val ∧ q.val < 2706 then
    let i : Fin 676 := ⟨(q.val-2)/4,by omega⟩
    (H i (nodes z i.castSucc) - nodes z i.succ) ⟨(q.val-2)%4,by omega⟩
  else 0

theorem graphAndJumps_split (b X H) (z : RowArray) :
    graphAndJumps b X H z =
      injectLeft (graphRows b X frozenLeft (nodes z 0)) + jumpRowsOnly H z := by
  funext q
  by_cases h : q.val < 2
  · have e : q = 0 ∨ q = 1 := by
      have : q.val = 0 ∨ q.val = 1 := by omega
      rcases this with e | e
      · exact Or.inl (Fin.ext e)
      · exact Or.inr (Fin.ext e)
    rcases e with e | e <;> subst q <;>
      norm_num [graphAndJumps,injectLeft,jumpRowsOnly,Pi.single_apply]
  · have h0 : q ≠ 0 := by intro e; subst q; exact h (by decide)
    have h1 : q ≠ 1 := by intro e; subst q; exact h (by decide)
    simp [graphAndJumps,injectLeft,jumpRowsOnly,Pi.single_apply,h,le_of_not_gt h,
      h0,h1,Ne.symm h0,Ne.symm h1]

theorem frozenMap_injectLeft (v : CutoffPoint) (q : Row) :
    frozenMap (injectLeft v) q =
      ((entry q 0 : ℝ)*v 0 + (entry q 1 : ℝ)*v 1) / (rowWeight q : ℝ) := by
  simp [frozenMap,injectLeft,ContinuousLinearMap.sum_apply,Pi.single_apply,mul_add,mul_ite,
    Finset.sum_add_distrib,div_eq_inv_mul]

def jumpRemainder (H : SegmentEndpoints) (z : RowArray) (n : ℕ := 43) : RowArray :=
  frozenMap (jumpRowsOnly H z) - scaledJumps n z

theorem systemRemainder_split (b X H) (z : RowArray) :
    systemRemainder b X H z =
      frozenMap (injectLeft (graphRows b X frozenLeft (nodes z 0))) + jumpRemainder H z := by
  rw [systemRemainder,graphAndJumps_split,map_add,jumpRemainder]
  abel

#print axioms graphAndJumps_split
#print axioms frozenMap_injectLeft
#print axioms systemRemainder_split

theorem differentiableAt_graphAndJumps {b X H} {z : RowArray}
    (left : DifferentiableAt ℝ (fun w => graphRows b X frozenLeft (nodes w 0)) z)
    (segments : ∀ i : Fin 676, DifferentiableAt ℝ (H i) (nodes z i.castSucc)) :
    DifferentiableAt ℝ (graphAndJumps b X H) z := by
  have node (j : Fin 677) : DifferentiableAt ℝ (fun w : RowArray => nodes w j) z := by
    apply differentiableAt_pi.mpr
    intro k
    simp only [nodes,displacement,Pi.add_apply]
    fun_prop
  apply differentiableAt_pi.mpr
  intro q
  by_cases h : q.val < 2
  · simpa only [graphAndJumps,dif_pos h] using (differentiableAt_pi.mp left) ⟨q.val,h⟩
  by_cases h' : q.val < 2706
  · let i : Fin 676 := ⟨(q.val-2)/4,by omega⟩
    let k : Fin 4 := ⟨(q.val-2)%4,by omega⟩
    simpa only [graphAndJumps,dif_neg h,dif_pos h',Function.comp_apply,Pi.sub_apply,i,k] using
      (differentiableAt_pi.mp (((segments i).comp z (node i.castSucc)).sub (node i.succ))) k
  · simp only [graphAndJumps,dif_neg h,dif_neg h']
    fun_prop

#print axioms differentiableAt_graphAndJumps
end HopfSpec.MixedReport
