import Round2uFrozenCoeff
noncomputable section
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch FrozenMatching

theorem nodeRow_eq_iff (a : Fin 677) (k : Fin 4) (j : Row) :
    nodeRow a k=j ↔ a=node j ∧ k=axis j := by
  constructor
  · intro h
    have v:=congrArg Fin.val h
    change 4*a.val+k.val=j.val at v
    constructor <;> apply Fin.ext
    · change a.val=j.val/4; omega
    · change k.val=j.val%4; omega
  · rintro ⟨rfl,rfl⟩
    apply Fin.ext; change 4*(j.val/4)+j.val%4=j.val; omega

theorem displacement_single (j : Row) (a : Fin 677) :
    displacement (Pi.single j 1) a =
      if a=node j then Pi.single (axis j) (nodeWeight (node j):ℝ) else 0 := by
  ext k
  by_cases ha : a=node j
  · subst a
    simp [displacement,Pi.single_apply,nodeRow_eq_iff]
  · have ne : j≠nodeRow a k := fun h=> ha ((nodeRow_eq_iff a k j).mp h.symm).1
    simp [displacement,ha,Pi.single_apply,ne]

#print axioms displacement_single
end HopfSpec.MixedReport.FrozenRows
