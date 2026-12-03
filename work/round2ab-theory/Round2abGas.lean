import HopfSpec.BurntCoordinates

noncomputable section
namespace HopfSpec.ParamModes

private theorem gas_data {b : SaddleBlocks} {a : ℝ} (hm : b.matrix=burntJacobian a) :
    b.A=(1-2*zndVolume 0+gammaG*freshEnergy)/diffusivity ∧ b.B= -gammaG/diffusivity ∧
    b.C=zndVolume 0*(zndVolume 0-1-gammaG*freshEnergy)/diffusivity ∧ b.D= -(zndVolume 0)/diffusivity ∧
    b.H= -(zndVolume 0)*heat/diffusivity ∧ b.m=(zndVolume 0)^2/diffusivity := by
  have e (i j : Fin 4) := congrFun (congrFun hm i) j
  exact ⟨e 0 0,e 0 1,e 1 0,e 1 1,e 1 2,e 2 3⟩

private theorem opposite_unique {p n q r : ℝ}
    (hp : 0<p) (hr : r<0) (hs : p+n=q+r) (hd : p*n=q*r) :
    p=q ∧ n=r := by
  have eq : n=q+r-p := by linarith
  rw [eq] at hd
  have prod : (p-q)*(p-r)=0 := by nlinarith only [hd]
  have h := (mul_eq_zero.mp prod).resolve_right (sub_ne_zero.mpr (hr.trans hp).ne')
  exact ⟨sub_eq_zero.mp h,by linarith⟩

theorem fixed_entries {b c : SaddleBlocks} {a a₀ : ℝ}
    (hm : b.matrix=burntJacobian a) (hm₀ : c.matrix=burntJacobian a₀) :
    b.A=c.A ∧ b.B=c.B ∧ b.C=c.C ∧ b.D=c.D ∧ b.H=c.H ∧ b.m=c.m ∧ b.gp=c.gp ∧ b.gn=c.gn := by
  obtain ⟨a₁,b₁,c₁,d₁,h₁,m₁⟩ := gas_data hm
  obtain ⟨a₂,b₂,c₂,d₂,h₂,m₂⟩ := gas_data hm₀
  have A := a₁.trans a₂.symm
  have B := b₁.trans b₂.symm
  have C := c₁.trans c₂.symm
  have D := d₁.trans d₂.symm
  exact ⟨A,B,C,D,h₁.trans h₂.symm,m₁.trans m₂.symm,
    opposite_unique b.gp_pos c.gn_neg (by rw [b.gas_sum,c.gas_sum,A,D])
      (by rw [b.gas_prod,c.gas_prod,A,B,C,D])⟩
end HopfSpec.ParamModes
