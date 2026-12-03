import HopfSpec.ODEMesh

open Set Filter Metric
open scoped Topology
namespace HopfSpec
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Continue uniform local steps in an invariant set. Local uniqueness on a
larger region identifies the finite solutions on overlaps. -/
theorem continue_invariant_steps {F : E → E} {A B : Set E} {K : NNReal} {h : ℝ}
    (hh : 0 < h) (hab : A ⊆ B) (lip : LipschitzOnWith K F B)
    (step : ∀ s : ℝ, ∀ b ∈ A, ∃ u, u s = b ∧ solvesOn (fun _ => F) u s (s+h) ∧
      ∀ t ∈ Icc s (s+h), u t ∈ A) {b : E} (hb : b ∈ A) :
    ∃ u : ℝ → E, u 0 = b ∧ ∀ t ∈ Ici (0:ℝ),
      HasDerivWithinAt u (F (u t)) (Ici 0) t ∧ u t ∈ A := by
  have fin (n : ℕ) : ∃ u, u 0 = b ∧ solvesOn (fun _ => F) u 0 (n*h) ∧
      ∀ t ∈ Icc (0:ℝ) (n*h), u t ∈ A := by
    induction n with
    | zero =>
      refine ⟨fun _ => b,rfl,?_,fun _ _ => hb⟩
      simp only [Nat.cast_zero,zero_mul,solvesOn,Icc_self]
      exact fun _ _ => HasFDerivWithinAt.singleton
    | succ n ih =>
      obtain ⟨u,hu₀,hu,hum⟩ := ih
      have hn : 0 ≤ (n:ℝ)*h := mul_nonneg (Nat.cast_nonneg _) hh.le
      obtain ⟨v,hv₀,hv,hvm⟩ := step (n*h) _ (hum _ ⟨hn,le_rfl⟩)
      obtain ⟨w,hw,hl,hr⟩ := joinExactSegments hn (le_add_of_nonneg_right hh.le) hu hv hv₀
      rw [Nat.cast_succ,add_mul,one_mul]
      refine ⟨w,(hl ⟨le_rfl,hn⟩).trans hu₀,hw,?_⟩
      intro t ht
      by_cases hle : t ≤ n*h
      · rw [hl ⟨ht.1,hle⟩]; exact hum _ ⟨ht.1,hle⟩
      · have hright : t ∈ Icc ((n:ℝ)*h) (n*h+h) := ⟨(not_le.mp hle).le,ht.2⟩
        rw [hr hright]; exact hvm _ hright
  have anyT (T : ℝ) : ∃ u, u 0 = b ∧ solvesOn (fun _ => F) u 0 T ∧
      ∀ t ∈ Icc (0:ℝ) T, u t ∈ A := by
    obtain ⟨n,hn⟩ := exists_nat_gt (T/h)
    have hT := ((div_lt_iff₀ hh).mp hn).le
    obtain ⟨u,h₀,hu,hm⟩ := fin n
    have sub := Icc_subset_Icc_right (a := (0:ℝ)) hT
    exact ⟨u,h₀,fun t ht => (hu t (sub ht)).mono sub,fun t ht => hm t (sub ht)⟩
  choose f hf₀ hf hm using anyT
  have same (T S t : ℝ) (ht : 0 ≤ t) (hT : t ≤ T) (hS : t ≤ S) : f T t = f S t := by
    have localSol (R : ℝ) (hr : t ≤ R) : solvesOn (fun _ => F) (f R) 0 t :=
      fun x hx => (hf R x ⟨hx.1,hx.2.trans hr⟩).mono (Icc_subset_Icc_right hr)
    have h₁ := localSol T hT
    have h₂ := localSol S hS
    exact ODE_solution_unique_of_mem_Icc_right (v := fun _ => F) (s := fun _ => B)
      (fun _ _ => lip) (fun x hx => (h₁ x hx).continuousWithinAt)
      (fun x hx => (h₁ x (Ico_subset_Icc_self hx)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hx))
      (fun x hx => hab (hm T x ⟨hx.1,hx.2.le.trans hT⟩))
      (fun x hx => (h₂ x hx).continuousWithinAt)
      (fun x hx => (h₂ x (Ico_subset_Icc_self hx)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hx))
      (fun x hx => hab (hm S x ⟨hx.1,hx.2.le.trans hS⟩)) ((hf₀ T).trans (hf₀ S).symm) ⟨ht,le_rfl⟩
  let u := fun t => f (t+1) t
  refine ⟨u,hf₀ _,?_⟩
  intro t ht
  have hlim : Icc 0 (t+2) ∈ 𝓝[Ici 0] t :=
    inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (by linarith)))
  have he : u =ᶠ[𝓝[Ici 0] t] f (t+2) := by
    filter_upwards [hlim] with x hx
    exact same (x+1) (t+2) x hx.1 (by linarith) hx.2
  have hpt : u t = f (t+2) t := same _ _ t ht (by linarith) (by linarith)
  refine ⟨?_,hm _ t ⟨ht,show t ≤ t+1 by linarith⟩⟩
  rw [hpt]
  exact ((hf (t+2) t ⟨ht,by linarith⟩).mono_of_mem_nhdsWithin hlim).congr_of_eventuallyEq he hpt

end HopfSpec
