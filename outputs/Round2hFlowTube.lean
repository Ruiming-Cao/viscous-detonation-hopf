import Round2hFlowLinear
import QuadraticTaylorSmooth

noncomputable section
open Set Metric Filter
open scoped Topology NNReal ContDiff
namespace HopfSpec.PhysicalFlow
open MovingChart

abbrev scaledField (x : ProfilePoint) := (1/4:ℝ) • baseField x

theorem scaled_smooth {x : ProfilePoint} (hx : CoarseEuler.admissible x) :
    ContDiffAt ℝ ∞ scaledField x := by
  have vol : Continuous volume := by unfold volume; fun_prop
  have gapc : Continuous gap := by unfold gap; fun_prop
  have eqf : scaledField =ᶠ[𝓝 x] (fun y => (1/4:ℝ) • MovingField.rhs y) := by
    filter_upwards [vol.continuousAt (Ioi_mem_nhds hx.1),gapc.continuousAt (Ioi_mem_nhds hx.2)] with y hy hz
    rw [scaledField,MovingField.rhs_physical hy hz]
  exact ((MovingField.rhs_smooth hx.2).const_smul (1/4:ℝ)).congr_of_eventuallyEq eqf

theorem regular_tube {c : ℝ → ProfilePoint} (cc : ContinuousOn c unitSegment)
    (ac : ∀ t∈unitSegment, CoarseEuler.admissible (c t)) :
    ∃ (S : Set ProfilePoint) (K H : ℝ≥0) (R : ℝ), 1≤(K:ℝ) ∧ 0<R ∧ Convex ℝ S ∧
      (∀ z∈S, CoarseEuler.admissible z) ∧
      (∀ z∈S, DifferentiableAt ℝ scaledField z) ∧
      (∀ z∈S, ‖fderiv ℝ scaledField z‖≤K) ∧
      LipschitzOnWith H (fderiv ℝ scaledField) S ∧
      ∀ t∈unitSegment, ∀ h : ProfilePoint, ‖h‖≤R → c t+h∈S := by
  let P := c '' unitSegment
  have compact : IsCompact P := isCompact_Icc.image_of_continuousOn cc
  have nonempty : P.Nonempty := ⟨c 0,0,left_mem_Icc.mpr zero_le_one,rfl⟩
  have hot {z} (hz : z∈P) : CoarseEuler.admissible z := by
    obtain ⟨t,ht,rfl⟩ := hz
    exact ac t ht
  have ce (i : Fin 4) := (continuous_apply i (π:=fun _ => ℝ)).continuousOn (s:=P)
  choose l hl lm using fun i => compact.exists_isMinOn nonempty (ce i)
  choose r _ rm using fun i => compact.exists_isMaxOn nonempty (ce i)
  let R := min (volume (l 0)) (gap (l 1)) / 2
  have hr : 0<R := by dsimp only [R]; exact div_pos (lt_min (hot (hl 0)).1 (hot (hl 1)).2) (by norm_num)
  let S := Icc (fun i => l i i-R) (fun i => r i i+R)
  have hs {z} (hz : z∈S) : CoarseEuler.admissible z := by
    have lo := hz.1
    have hv : R+R ≤ volume (l 0) := by dsimp only [R]; linarith only [min_le_left (volume (l 0)) (gap (l 1))]
    have hg : R+R ≤ gap (l 1) := by dsimp only [R]; linarith only [min_le_right (volume (l 0)) (gap (l 1))]
    constructor
    · have a : l 0 0-R≤z 0 := lo 0
      unfold volume at *
      linarith only [hr,hv,a]
    · have a : l 1 1-R≤z 1 := lo 1
      unfold gap at *
      linarith only [hr,hg,a]
  have sm z (hz : z∈S) := scaled_smooth (hs hz)
  have sm1 z (hz : z∈S) : ContDiffAt ℝ 2 (fderiv ℝ scaledField) z :=
    (sm z hz).fderiv_right (m:=2) (WithTop.coe_le_coe.mpr le_top)
  have sm2 z (hz : z∈S) : ContDiffAt ℝ 1 (fderiv ℝ (fderiv ℝ scaledField)) z :=
    (sm1 z hz).fderiv_right (m:=1) (by norm_num)
  have compactS : IsCompact S := isCompact_Icc
  obtain ⟨k,hk⟩ := compactS.exists_bound_of_continuousOn
    (show ContinuousOn (fderiv ℝ scaledField) S from fun z hz => (sm1 z hz).continuousAt.continuousWithinAt)
  obtain ⟨a,ha⟩ := compactS.exists_bound_of_continuousOn (f := fderiv ℝ (fderiv ℝ scaledField))
    (show ContinuousOn (fderiv ℝ (fderiv ℝ scaledField)) S from
      fun z hz => (sm2 z hz).continuousAt.continuousWithinAt)
  let K : ℝ≥0 := max 1 k.toNNReal
  have k1 : (1:ℝ)≤K := by exact_mod_cast (le_max_left (1:ℝ≥0) k.toNNReal)
  have k2 : k≤(K:ℝ) := (Real.le_coe_toNNReal k).trans (NNReal.coe_le_coe.mpr (le_max_right ..))
  have cv : Convex ℝ S := convex_Icc _ _
  refine ⟨S,K,a.toNNReal,R,k1,hr,cv,fun _ hz => hs hz,
    fun z hz => (sm z hz).differentiableAt (by simp),fun z hz => (hk z hz).trans k2,
    cv.lipschitzOnWith_of_nnnorm_fderiv_le (fun z hz => (sm1 z hz).differentiableAt (by norm_num))
      (fun z hz => NNReal.coe_le_coe.mp ((ha z hz).trans (Real.le_coe_toNNReal _))),?_⟩
  intro t ht w hw
  have hp : c t∈P := ⟨t,ht,rfl⟩
  have wh i : |w i|≤R := (norm_le_pi_norm w i).trans hw
  constructor
  · intro i
    have lz : l i i≤c t i := lm i hp
    change l i i-R≤c t i+w i
    linarith only [lz,(abs_le.mp (wh i)).1]
  · intro i
    have rz : c t i≤r i i := rm i hp
    change c t i+w i≤r i i+R
    linarith only [rz,(abs_le.mp (wh i)).2]

#print axioms regular_tube
end HopfSpec.PhysicalFlow


