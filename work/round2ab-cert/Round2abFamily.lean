import HopfSpec.BurntCoordinates

noncomputable section
open Set
namespace HopfSpec.ParamModes

/-- Extend the saddle-block construction of burnt_blocks_exist to the open positive axis. -/
theorem blocks_exist_pos {a : ℝ} (ha : 0 < a) :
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
  have hk : 0 < k := by
    unfold k ignition
    rw [if_pos (strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩)]
    exact mul_pos (rate_pos ha.le) (Real.exp_pos _)
  obtain ⟨gn,gp,hn,hp,hs,hd⟩ := split_quadratic (A+D) (A*D-B*C)
    (sub_neg.mpr ((mul_neg_of_pos_of_neg hA hD).trans (mul_pos_of_neg_of_neg hB hC)))
  obtain ⟨rn,rp,hn',hp',hs',hd'⟩ := split_quadratic (-m) (-(m*k)) (neg_neg_of_pos (mul_pos hm hk))
  exact ⟨⟨A,B,C,D,-v*heat/diffusivity,m,k,gp,gn,rp,rn,hB.ne,hm,hp,hn,hp',hn',
    (add_comm _ _).trans hs,(mul_comm _ _).trans hd,(add_comm _ _).trans hs',(mul_comm _ _).trans hd'⟩,
    by simp [SaddleBlocks.matrix,burntJacobian,A,B,C,D,m,k,v,P,neg_div]⟩


def physicalBlocks (a : ℝ) : SaddleBlocks :=
  if ha : 0<a then (blocks_exist_pos ha).choose
  else (blocks_exist_pos (a := 1) zero_lt_one).choose

theorem physicalBlocks_matrix {a : ℝ} (ha : 0<a) :
    (physicalBlocks a).matrix = burntJacobian a := by
  simpa [physicalBlocks,ha] using (blocks_exist_pos ha).choose_spec

private theorem split_unique {p n q r : ℝ}
    (hp : 0<p) (hr : r<0) (hs : p+n=q+r) (hd : p*n=q*r) :
    p=q ∧ n=r := by
  have eq : n=q+r-p := by linarith
  rw [eq] at hd
  have prod : (p-q)*(p-r)=0 := by nlinarith only [hd]
  have h := (mul_eq_zero.mp prod).resolve_right (sub_ne_zero.mpr (hr.trans hp).ne')
  exact ⟨sub_eq_zero.mp h,by linarith⟩

theorem blocks_matrix_injective : Function.Injective SaddleBlocks.matrix := by
  intro b c h
  have e (i j : Fin 4) := congrFun (congrFun h i) j
  have A : b.A=c.A := e 0 0
  have B : b.B=c.B := e 0 1
  have C : b.C=c.C := e 1 0
  have D : b.D=c.D := e 1 1
  have H : b.H=c.H := e 1 2
  have m : b.m=c.m := e 2 3
  have k : b.k=c.k := e 3 2
  obtain ⟨gp,gn⟩ := split_unique b.gp_pos c.gn_neg
    (by rw [b.gas_sum,c.gas_sum,A,D]) (by rw [b.gas_prod,c.gas_prod,A,B,C,D])
  obtain ⟨rp,rn⟩ := split_unique b.rp_pos c.rn_neg
    (by rw [b.chem_sum,c.chem_sum,m]) (by rw [b.chem_prod,c.chem_prod,m,k])
  cases b; cases c
  congr

theorem physicalBlocks_eq {a : ℝ} (ha : 0<a) {b : SaddleBlocks} (hm : b.matrix=burntJacobian a) :
    physicalBlocks a=b := blocks_matrix_injective ((physicalBlocks_matrix ha).trans hm.symm)

end HopfSpec.ParamModes
