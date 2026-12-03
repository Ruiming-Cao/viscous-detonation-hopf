import Round2jPrefix

namespace HopfSpec.MixedReport
open PhysicalMatching

/-- Global arc 464+a+j, with j running through a consecutive certified block. -/
def batchIndex {m : ℕ} (a : ℕ) (ha : a+m≤207) (j : Fin m) : Fin 256 :=
  ⟨48+a+j.val,by have := j.isLt; omega⟩

/-- Combine consecutive reports without repeating the endpoint they share. -/
theorem join_reports {P : Fin 256 → Prop} {m n a : ℕ} (ha : a+(m+n)≤207)
    (first : ∀ j : Fin m, P (batchIndex a (by omega) j))
    (second : ∀ j : Fin n, P (batchIndex (a+m) (by omega) j)) :
    ∀ j : Fin (m+n), P (batchIndex a ha j) := by
  intro j
  by_cases h : j.val<m
  · exact first ⟨j.val,h⟩
  · let t : Fin n := ⟨j.val-m,by have := j.isLt; omega⟩
    have eqn : batchIndex (a+m) (by omega) t=batchIndex a ha j := Fin.ext (by
      change 48+(a+m)+(j.val-m)=48+a+j.val
      omega)
    exact eqn ▸ second t

theorem prefix_of_indexed {P : Fin 256 → Prop} {m : ℕ} (hm : m≤207)
    (h : ∀ j : Fin m, P (batchIndex 0 (by omega) j)) (i : Fin 256) (hi : activeArc m i) : P i := by
  obtain ⟨hl,hu⟩ := hi
  let j : Fin m := ⟨i.val-48,by omega⟩
  have e : batchIndex 0 (by omega) j=i := Fin.ext (by change 48+0+(i.val-48)=i.val; omega)
  exact e ▸ h j
end HopfSpec.MixedReport
