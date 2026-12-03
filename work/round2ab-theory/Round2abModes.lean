import Round2abGas
import HopfSpec.FastWeight
import HopfSpec.RateSmooth
import Mathlib.Analysis.SpecialFunctions.Sqrt

noncomputable section
open Filter Set
open scoped Topology ContDiff
namespace HopfSpec.ParamModes

def mass := (zndVolume 0)^2/diffusivity
def chem (a : ℝ) := rate a * ignition a (zndTemperature 0)
private def disc (a : ℝ) := mass^2+4*mass*chem a
def posRoot (a : ℝ) := (-mass+Real.sqrt (disc a))/2
def negRoot (a : ℝ) := (-mass-Real.sqrt (disc a))/2

theorem chem_smooth : ContDiff ℝ ∞ chem := by
  have ht:=strongBranch_hot (z:=0) ⟨le_rfl,zero_le_one⟩
  change ContDiff ℝ ∞ (fun a => rate a * ignition a (zndTemperature 0))
  simp only [ignition,if_pos ht]
  exact rate_smooth.mul ((contDiff_id.neg.div_const _).exp)

theorem mass_pos : 0 < mass := by
  have h:= (strongBranch_volume_bounds (z:=0) ⟨le_rfl,zero_le_one⟩).1
  unfold mass diffusivity
  have v : 0<zndVolume 0 := lt_trans (by norm_num) h
  positivity

theorem roots_smooth {a : ℝ} (ha : 0≤a) : ContDiffAt ℝ ∞ posRoot a ∧ ContDiffAt ℝ ∞ negRoot a := by
  have ht:=strongBranch_hot (z:=0) ⟨le_rfl,zero_le_one⟩
  have k : 0<chem a := by rw [chem,ignition,if_pos ht]; exact mul_pos (rate_pos ha) (Real.exp_pos _)
  have d : 0<disc a := add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (mul_pos (by norm_num) mass_pos) k)
  have sm : ContDiff ℝ ∞ disc := contDiff_const.add (contDiff_const.mul chem_smooth)
  have rt := sm.contDiffAt.sqrt d.ne'
  exact ⟨(contDiffAt_const.add rt).div_const 2,(contDiffAt_const.sub rt).div_const 2⟩

theorem mass_chem_eq {b : SaddleBlocks} {a : ℝ} (hm : b.matrix=burntJacobian a) :
    b.m=mass ∧ b.k=chem a :=
  ⟨congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 2 3) hm,
   congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 3 2) hm⟩

theorem roots_eq {b : SaddleBlocks} {a : ℝ} (hm : b.matrix=burntJacobian a) :
    b.rp=posRoot a ∧ b.rn=negRoot a := by
  obtain ⟨m,k⟩ := mass_chem_eq hm
  have d : disc a = (b.rp-b.rn)^2 := by
    calc disc a = b.m^2-4*(b.rp*b.rn) := by rw [disc,←m,←k,b.chem_prod]; ring
         _ = (b.rp-b.rn)^2 := by rw [show b.m= -(b.rp+b.rn) by linarith only [b.chem_sum]]; ring
  have h := (sub_pos.mpr (b.rn_neg.trans b.rp_pos)).le
  simp only [posRoot,negRoot,d,Real.sqrt_sq h,←m]
  constructor <;> linarith only [b.chem_sum]

theorem entries_eq {b c : SaddleBlocks} {a a₀ : ℝ}
    (hm : b.matrix=burntJacobian a) (hm₀ : c.matrix=burntJacobian a₀) :
    b.A=c.A ∧ b.B=c.B ∧ b.C=c.C ∧ b.D=c.D ∧ b.H=c.H ∧ b.m=c.m ∧ b.gp=c.gp ∧ b.gn=c.gn :=
  fixed_entries hm hm₀

#print axioms chem_smooth
#print axioms roots_smooth
#print axioms roots_eq
#print axioms entries_eq
end HopfSpec.ParamModes
