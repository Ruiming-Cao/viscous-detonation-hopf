import LeftSection

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

/-- A physical two-plane represented over a pair of coordinate rows. -/
def PlaneChart (L : CutoffPoint →L[ℝ] ProfilePoint) : Prop :=
  ∃ (i j : Fin 4) (u v : ProfilePoint), i ≠ j ∧
    u i=1 ∧ u j=0 ∧ v i=0 ∧ v j=1 ∧ ‖u‖≤1 ∧ ‖v‖≤1 ∧
    range L = {w | ∃ s t : ℝ, w=s • u+t • v}

/-- Cramer's rule with the largest absolute two-row minor. -/
theorem maximal_minor_chart {L : CutoffPoint →L[ℝ] ProfilePoint}
    (inj : Function.Injective L) : PlaneChart L := by
  let e : CutoffPoint := ![1,0]
  let f : CutoffPoint := ![0,1]
  let a := L e
  let b := L f
  let D (i j : Fin 4) := a i*b j-a j*b i
  obtain ⟨⟨i,j⟩,_,maximal⟩ := Finset.exists_max_image Finset.univ
    (fun ij : Fin 4 × Fin 4 => |D ij.1 ij.2|) Finset.univ_nonempty
  have mx k l : |D k l|≤|D i j| := maximal (k,l) (Finset.mem_univ _)
  have vec (s t : ℝ) : L (s • e+t • f)=s • a+t • b := by simp [a,b]
  have dn : D i j≠0 := by
    intro dz
    have allD k l : D k l=0 := abs_nonpos_iff.mp (by simpa [dz] using mx k l)
    have az : a≠0 := by
      intro h
      have he := inj (h.trans L.map_zero.symm)
      exact (by norm_num [e] : e 0≠(0:CutoffPoint) 0) (congrFun he 0)
    obtain ⟨k,hk⟩ : ∃ k, a k≠0 := by
      by_contra! hn
      exact az (funext hn)
    have dep : L ((b k) • e+(-a k) • f)=L 0 := by
      rw [vec,map_zero]; funext l
      change b k*a l+-a k*b l=0
      simpa [D,sub_eq_add_neg,mul_comm] using allD l k
    have contra := congrFun (inj dep) 1
    change b k*0+ -a k*1=0 at contra
    exact hk (by linarith only [contra])
  let u : ProfilePoint := fun k => D k j / D i j
  let v : ProfilePoint := fun k => D i k / D i j
  have bd (x : ℝ) (hx : |x|≤|D i j|) : |x/D i j|≤1 := by
    rw [abs_div,div_le_one (abs_pos.mpr dn)]; exact hx
  refine ⟨i,j,u,v,?_,by simp [u,dn],by simp [u,D],by simp [v,D],by simp [v,dn],?_,?_,?_⟩
  · rintro rfl; exact dn (by simp [D])
  · exact (pi_norm_le_iff_of_nonneg zero_le_one).2 (fun k => bd _ (mx k j))
  · exact (pi_norm_le_iff_of_nonneg zero_le_one).2 (fun k => bd _ (mx i k))
  ext w
  constructor
  · rintro ⟨x,rfl⟩
    have split : x=x 0 • e+x 1 • f := by funext k; fin_cases k <;> simp [e,f]
    rw [split,vec]
    refine ⟨x 0*a i+x 1*b i,x 0*a j+x 1*b j,?_⟩
    funext k
    change x 0*a k+x 1*b k = _*(D k j/D i j)+_*(D i k/D i j)
    field_simp [dn]; unfold D; ring
  · rintro ⟨s,t,rfl⟩
    refine ⟨((s*b j-t*b i)/D i j) • e+((t*a i-s*a j)/D i j) • f,?_⟩
    rw [vec]; funext k
    change _*a k+_*b k=s*(D k j/D i j)+t*(D i k/D i j)
    field_simp [dn]; unfold D; ring

#print axioms maximal_minor_chart
end HopfSpec.LeftFrame
