import QuadraticMovingChart
import HopfSpec.BurntResidualSmooth

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec.MovingField
open MovingChart

private abbrev V := zndVolume 0
private abbrev P := gammaG*freshEnergy
def a00 : ℝ := 20*(1-2*V+P)
def a10 : ℝ := 20*V*(V-1-P)
def eg : ℝ := 3*V/2-1-P
def energy (x : ProfilePoint) := eg*x 0-x 1-heat*(x 2+x 3)+(x 0)^2/2
def burn (x : ProfilePoint) := Real.exp (-leftParam*(gap x)⁻¹)

/-- Order-zero evaluation of the polynomial/Arrhenius recurrence in the direct integration. -/
def rhs (x : ProfilePoint) : ProfilePoint :=
  let v2 := (x 0)^2+2*V*x 0+V^2
  let dz := 20*v2*x 3
  ![a00*x 0-4*x 1-20*(x 0)^2,
    a10*x 0-20*V*(x 1+heat*(x 2+x 3))+20*x 0*energy x,
    dz, rate leftParam*burn x*x 2-dz]

theorem rhs_physical {x : ProfilePoint} (hv : 0<volume x) (hg : 0<gap x) :
    rhs x=baseField x := by
  rw [←core_physical x hv hg]
  obtain ⟨m,e⟩ := burntGas_zeros
  unfold gasMomentum at m
  unfold gasEnergy at e
  funext i
  fin_cases i <;> simp [rhs,core,volume,temp,gasMomentum,gasEnergy,energy,eg,a00,a10,P,
    burn,diffusivity,gammaG] <;> try ring
  · simp only [gammaG] at m
    linear_combination -20*m
  · simp only [gammaG] at e
    linear_combination -20*(V+x 0)*e

/-- Tangent evaluation for one arbitrary initial-state direction. -/
def tangent (x d : ProfilePoint) : ProfilePoint :=
  let e' := eg*d 0-d 1-heat*(d 2+d 3)+(2*x 0*d 0)/2
  let v2 := (x 0)^2+2*V*x 0+V^2
  let dz' := 20*((2*x 0*d 0+2*V*d 0)*x 3+v2*d 3)
  let b' := burn x*((-leftParam)*(-d 1 / (gap x)^2))
  ![a00*d 0-4*d 1-20*(2*x 0*d 0),
    a10*d 0-20*V*(d 1+heat*(d 2+d 3))+20*(d 0*energy x+x 0*e'),
    dz', rate leftParam*(b'*x 2+burn x*d 2)-dz']

private theorem rhs_curve {y : ℝ→ProfilePoint} {d : ProfilePoint} {t : ℝ}
    (dy : HasDerivAt y d t) (hg : gap (y t) ≠ 0) :
    HasDerivAt (fun s=>rhs (y s)) (tangent (y t) d) t := by
  have a (i : Fin 4) := hasDerivAt_pi.mp dy i
  have g := ((a 1).const_add (zndTemperature 0)).sub_const ignitionTemp
  have b := ((g.inv hg).const_mul (-leftParam)).exp
  have ee := (((((a 0).const_mul eg).sub (a 1)).sub (((a 2).add (a 3)).const_mul heat)).add
    (((a 0).pow 2).div_const 2))
  have vv := ((((a 0).pow 2).add ((a 0).const_mul (2*V))).add_const (V^2))
  have zz := (vv.mul (a 3)).const_mul 20
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · convert (((a 0).const_mul a00).sub ((a 1).const_mul 4)).sub (((a 0).pow 2).const_mul 20) using 1
    simp [rhs,tangent]
  · convert (((a 0).const_mul a10).sub (((a 1).add (((a 2).add (a 3)).const_mul heat)).const_mul (20*V))).add
      (((a 0).mul ee).const_mul 20) using 1
    all_goals first | (funext s; simp [rhs,tangent,energy]; ring) | simp [rhs,tangent,energy]
  · convert zz using 1
    all_goals first | (funext s; simp [rhs,tangent]; ring) | simp [rhs,tangent]
  · convert (((b.mul (a 2)).const_mul (rate leftParam)).sub zz) using 1
    all_goals
      try funext s
      simp only [rhs,tangent,burn,gap,Matrix.cons_val_three,Matrix.cons_val_two,Matrix.cons_val_one,Matrix.cons_val_zero]
      norm_num
    ring

theorem tangent_physical {x : ProfilePoint} (hv : 0<volume x) (hg : 0<gap x) (d : ProfilePoint) :
    tangent x d=fderiv ℝ baseField x d := by
  let y := fun t : ℝ => t • d+x
  have init : y 0=x := by simp [y]
  have dy : HasDerivAt y d 0 := by simpa [y] using (((hasDerivAt_id (0:ℝ)).smul_const d).add_const x)
  have eqn : (fun t => rhs (y t)) =ᶠ[𝓝 0] (fun t => baseField (y t)) := by
    have cv : ContinuousAt (fun t => volume (y t)) 0 := by unfold volume; fun_prop
    have cg : ContinuousAt (fun t => gap (y t)) 0 := by unfold gap; fun_prop
    filter_upwards [cv (Ioi_mem_nhds (init ▸ hv : 0<volume (y 0))),
      cg (Ioi_mem_nhds (init ▸ hg : 0<gap (y 0)))] with t h₁ h₂
    exact rhs_physical h₁ h₂
  have dr := (rhs_curve dy (init ▸ hg.ne')).congr_of_eventuallyEq eqn.symm
  have hs := (field_hot_smooth leftParam (show 0<(burntPoint+x) 0 from hv)
    (show ignitionTemp<(burntPoint+x) 1 from sub_pos.mp hg)).comp x (contDiffAt_const.add contDiffAt_id)
  have db : DifferentiableAt ℝ baseField x := hs.differentiableAt (by norm_num)
  simpa only [init] using dr.unique (db.hasFDerivAt.comp_hasDerivAt_of_eq 0 dy init.symm)

#print axioms rhs_physical
#print axioms tangent_physical
end HopfSpec.MovingField
