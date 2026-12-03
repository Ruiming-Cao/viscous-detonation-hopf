import HopfSpec.BurntModes

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec

/-- Two real saddle blocks, with upper-right coupling only in the energy row. -/
structure SaddleBlocks where
  A : ℝ
  B : ℝ
  C : ℝ
  D : ℝ
  H : ℝ
  m : ℝ
  k : ℝ
  gp : ℝ
  gn : ℝ
  rp : ℝ
  rn : ℝ
  B_ne : B ≠ 0
  m_pos : 0 < m
  gp_pos : 0 < gp
  gn_neg : gn < 0
  rp_pos : 0 < rp
  rn_neg : rn < 0
  gas_sum : gp+gn=A+D
  gas_prod : gp*gn=A*D-B*C
  chem_sum : rp+rn= -m
  chem_prod : rp*rn= -(m*k)

namespace SaddleBlocks
def speeds (b : SaddleBlocks) : ProfilePoint := ![b.gp,b.gn,b.rp,b.rn]
def matrix (b : SaddleBlocks) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![b.A,b.B,0,0; b.C,b.D,b.H,b.H; 0,0,0,b.m; 0,0,b.k,-b.m]

def fromModes (b : SaddleBlocks) (s : ℝ) (v : ProfilePoint) : ProfilePoint :=
  ![b.B*(v 0+v 1),(b.gp-b.A)*v 0+(b.gn-b.A)*v 1,
    s*b.m*(v 2+v 3),s*(b.rp*v 2+b.rn*v 3)]
def toModes (b : SaddleBlocks) (s : ℝ) (w : ProfilePoint) : ProfilePoint :=
  ![(b.B*w 1-(b.gn-b.A)*w 0)/(b.B*(b.gp-b.gn)),
    ((b.gp-b.A)*w 0-b.B*w 1)/(b.B*(b.gp-b.gn)),
    (b.m*w 3-b.rn*w 2)/(s*b.m*(b.rp-b.rn)),
    (b.rp*w 2-b.m*w 3)/(s*b.m*(b.rp-b.rn))]

def chart (b : SaddleBlocks) {s : ℝ} (hs : s ≠ 0) : ProfilePoint ≃L[ℝ] ProfilePoint :=
  LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ) {
    toFun := b.fromModes s, invFun := b.toModes s,
    map_add' := by intro x y; funext i; fin_cases i <;> simp [fromModes] <;> ring,
    map_smul' := by intro r x; funext i; fin_cases i <;> simp [fromModes] <;> ring,
    left_inv := by
      intro x; funext i
      have hg := (sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne'
      have hr := (sub_pos.mpr (b.rn_neg.trans b.rp_pos)).ne'
      fin_cases i <;> simp [toModes,fromModes] <;>
        field_simp [b.B_ne,b.m_pos.ne',hs,hg,hr] <;> ring,
    right_inv := by
      intro x; funext i
      have hg := (sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne'
      have hr := (sub_pos.mpr (b.rn_neg.trans b.rp_pos)).ne'
      fin_cases i <;> simp [toModes,fromModes] <;>
        field_simp [b.B_ne,b.m_pos.ne',hs,hg,hr] <;> ring }

private def feed (b : SaddleBlocks) (v : ProfilePoint) :=
  (b.H/(b.gp-b.gn))*((b.m+b.rp)*v 2+(b.m+b.rn)*v 3)
def mixing (b : SaddleBlocks) (v : ProfilePoint) : ProfilePoint :=
  ![b.feed v,-b.feed v,0,0]
def mixingBound (b : SaddleBlocks) : ℝ :=
  |b.H/(b.gp-b.gn)| * (|b.m+b.rp| + |b.m+b.rn|)

theorem mixing_le (b : SaddleBlocks) (v : ProfilePoint) :
    ‖b.mixing v‖ ≤ b.mixingBound*‖v‖ := by
  have hf : |b.feed v| ≤ b.mixingBound*‖v‖ := by
    unfold feed mixingBound
    rw [abs_mul,mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,add_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (norm_le_pi_norm v 2) (abs_nonneg _))
      (mul_le_mul_of_nonneg_left (norm_le_pi_norm v 3) (abs_nonneg _))
  have hn : 0 ≤ b.mixingBound*‖v‖ := (abs_nonneg _).trans hf
  apply (pi_norm_le_iff_of_nonneg hn).mpr
  intro i
  fin_cases i <;> simp [mixing,Real.norm_eq_abs,hf,hn]

/-- Scaling the species coordinates leaves a coupling of size s, including
in the event of an eigenvalue shared by the two blocks. -/
theorem conjugacy (b : SaddleBlocks) {s : ℝ} (hs : s ≠ 0) (v : ProfilePoint) :
    b.matrix.mulVec (b.chart hs v) =
      b.chart hs (fun i => b.speeds i * v i + s * b.mixing v i) := by
  have hg := (sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne'
  have gp : b.C*b.B+b.D*(b.gp-b.A) = (b.gp-b.A)*b.gp := by
    linear_combination b.gas_prod-b.gp*b.gas_sum
  have gn : b.C*b.B+b.D*(b.gn-b.A) = (b.gn-b.A)*b.gn := by
    linear_combination b.gas_prod-b.gn*b.gas_sum
  have rp : b.k*b.m-b.m*b.rp=b.rp^2 := by linear_combination b.chem_prod-b.rp*b.chem_sum
  have rn : b.k*b.m-b.m*b.rn=b.rn^2 := by linear_combination b.chem_prod-b.rn*b.chem_sum
  change b.matrix.mulVec (b.fromModes s v) =
    b.fromModes s (fun i => b.speeds i * v i + s * b.mixing v i)
  funext i
  fin_cases i <;> simp [matrix,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,fromModes,speeds,mixing,feed]
  · ring
  · field_simp [hg]
    linear_combination (b.gp-b.gn)*(v 0*gp+v 1*gn)
  · ring
  · linear_combination s*(v 2*rp+v 3*rn)

end SaddleBlocks

theorem burnt_blocks_exist {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ b : SaddleBlocks, b.matrix = burntJacobian a := by
  let v := zndVolume 0
  let P := gammaG*freshEnergy
  let A := (1-2*v+P)/diffusivity
  let B := -gammaG/diffusivity
  let C := v*(v-1-P)/diffusivity
  let D := -v/diffusivity
  let m := v^2/diffusivity
  let k := rate a*ignition a (zndTemperature 0)
  have hν : 0 < diffusivity := by norm_num [diffusivity]
  obtain ⟨hvₗ,hvᵤ⟩ := strongBranch_volume_bounds (z := 0) ⟨le_rfl,zero_le_one⟩
  have hv : 0 < v := lt_trans (by norm_num) hvₗ
  have hA : 0 < A := div_pos (by dsimp [v,P,gammaG,freshEnergy]; linarith only [hvᵤ]) hν
  have hB : B < 0 := div_neg_of_neg_of_pos (by norm_num [gammaG]) hν
  have hC : C < 0 := div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hv (by
    dsimp [v,P,gammaG,freshEnergy]; linarith only [hvᵤ])) hν
  have hD : D < 0 := div_neg_of_neg_of_pos (neg_neg_of_pos hv) hν
  have hm : 0 < m := div_pos (sq_pos_of_pos hv) hν
  have hk : 0 < k := mul_pos (rate_pos ((by norm_num [leftParam] : (0:ℝ) ≤ leftParam).trans ha.1))
    (lt_of_lt_of_le (by norm_num) (burntIgnition_certified ha).1)
  obtain ⟨gn,gp,hn,hp,hs,hd⟩ := split_quadratic (A+D) (A*D-B*C)
    (sub_neg.mpr ((mul_neg_of_pos_of_neg hA hD).trans (mul_pos_of_neg_of_neg hB hC)))
  obtain ⟨rn,rp,hn',hp',hs',hd'⟩ := split_quadratic (-m) (-(m*k)) (neg_neg_of_pos (mul_pos hm hk))
  exact ⟨⟨A,B,C,D,-v*heat/diffusivity,m,k,gp,gn,rp,rn,hB.ne,hm,hp,hn,hp',hn',
    (add_comm _ _).trans hs,(mul_comm _ _).trans hd,(add_comm _ _).trans hs',(mul_comm _ _).trans hd'⟩,
    by simp [SaddleBlocks.matrix,burntJacobian,A,B,C,D,m,k,v,P,neg_div]⟩

end HopfSpec
