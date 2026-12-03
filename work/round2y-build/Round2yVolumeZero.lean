import Round2qPhysical
import Mathlib.Analysis.Calculus.FDeriv.Extend

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec.MixedReport

theorem no_first_volume_zero {a t : ℝ} {W : ℝ → ProfilePoint}
    (ode : ∀ s, HasDerivAt W (profileField a (W s)) s)
    (left : ∀ᶠ s in 𝓝[<] t, 0<W s 0) (zero : W t 0=0) (energy : 0<W t 1) : False := by
  let v s := W s 0
  let g s := gasMomentum (W s 0) (W s 1)/diffusivity
  have dv (s : ℝ) : HasDerivAt v (profileField a (W s) 0) s := hasDerivAt_pi.mp (ode s) 0
  have cw : Continuous W := continuous_iff_continuousAt.mpr (fun s => (ode s).continuousAt)
  have cs (k : Fin 4) : Continuous (fun s => W s k) := (continuous_apply k).comp cw
  have cg : Continuous g := by
    unfold g gasMomentum
    fun_prop (disch := assumption)
  have eq : deriv v =ᶠ[𝓝[<] t] g := by
    filter_upwards [left] with s hs
    rw [(dv s).deriv,profileField_eq_components a hs.ne']
    rfl
  have d1 := hasDerivWithinAt_Iic_of_tendsto_deriv
    (s:=Set.univ) (fun s _ => (dv s).differentiableAt.differentiableWithinAt)
    (dv t).continuousAt.continuousWithinAt Filter.univ_mem
    (cg.continuousAt.continuousWithinAt.tendsto.congr' eq.symm)
  have d0 : profileField a (W t) 0=0 := by
    change -((W t 0*(pressure (liftProfilePoint (W t))-gammaG*freshEnergy-(1-W t 0)))/diffusivity)=0
    rw [zero]; simp
  have e := d1.derivWithin (uniqueDiffOn_Iic t t Set.right_mem_Iic)
  rw [(dv t).hasDerivWithinAt.derivWithin (uniqueDiffOn_Iic t t Set.right_mem_Iic),d0] at e
  dsimp only [g,gasMomentum] at e
  rw [zero] at e
  norm_num [gammaG,diffusivity] at e
  linarith
#print axioms no_first_volume_zero
end HopfSpec.MixedReport

