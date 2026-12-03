import Round2vColdEncoded
import Round2rRightMarker

noncomputable section
open Set Metric Filter
open scoped Topology ContDiff
namespace HopfSpec.VolumeFlow.Warm
open TransitionNodes
open Cold (E)

def source (y : ProfilePoint) : ℝ := rate leftParam * ignition leftParam (y 1) * (y 2-y 3)
def chem (y : ProfilePoint) : ProfilePoint := ![0,0,source y,source y]
def G (y : ProfilePoint) := Cold.F y + chem y

theorem source_smooth : ContDiff ℝ ∞ source :=
  (contDiff_const.mul ((ignition_all_smooth (a:=leftParam) (by norm_num [leftParam])).comp
    (contDiff_apply ℝ ℝ (1 : Fin 4)))).mul ((contDiff_apply ℝ ℝ _).sub (contDiff_apply ℝ ℝ _))

theorem chem_smooth : ContDiff ℝ ∞ chem := by
  apply contDiff_pi.mpr; intro k
  fin_cases k <;> first | exact contDiff_const | exact source_smooth

theorem smooth : ContDiff ℝ ∞ G := Cold.F_smooth.add chem_smooth

theorem in_window (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    encode (trajectory t x) ∈ window := last_four_window i hx ht

theorem conjugate {x : ProfilePoint} (hx : positive x) : E (baseField x)=G (encode x) := by
  have hv : 0<(burntPoint+x) 0 := hx
  rw [Cold.E_apply,baseField,profileField_eq_components leftParam hv.ne']
  ext k; fin_cases k <;> simp [G,Cold.F,chem,source,encode,burntPoint,gasEnergy,diffusivity] <;> ring

theorem encoded_state (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) :
    solvesOn (fun _ => G) (fun s => encode (trajectory s x)) 0 (1/4) := by
  intro s hs
  have val := last_four_valid i hx
  have d := (Cold.encode_hasFDerivAt _).comp_hasDerivWithinAt s (val.2.1 s hs)
  change HasDerivWithinAt _ (E (baseField (trajectory s x))) _ _ at d
  rw [conjugate (val.2.2 s hs)] at d
  exact d

theorem encoded_tangent (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (h : ProfilePoint) :
    solvesOn (fun s => fderiv ℝ G (encode (trajectory s x)))
      (fun s => E (fderiv ℝ (trajectory s) x h)) 0 (1/4) := by
  obtain ⟨V,_,dv,ode⟩ := (last_four_regular i hx).2
  intro s hs
  let y := trajectory s x
  have hy : positive y := (last_four_valid i hx).2.2 s hs
  have dh := E.hasFDerivAt.comp_hasDerivWithinAt s (ode h s hs)
  have df := E.hasFDerivAt.comp y ((field_smooth hy).differentiableAt (by simp)).hasFDerivAt
  have dg := ((smooth.differentiable (by simp) _).hasFDerivAt).comp y (Cold.encode_hasFDerivAt y)
  have cont : Continuous (fun z : ProfilePoint => (burntPoint+z) 0) := by fun_prop
  have eg : (E ∘ baseField) =ᶠ[𝓝 y] (G ∘ encode) := by
    filter_upwards [cont.continuousAt (Ioi_mem_nhds (show 0<(burntPoint+y) 0 from hy))] with z hz
    exact conjugate (x:=z) hz
  have eqv := DFunLike.congr_fun (df.fderiv.symm.trans (eg.fderiv_eq.trans dg.fderiv)) (V s h)
  change E (fderiv ℝ baseField (trajectory s x) (V s h)) =
    fderiv ℝ G (encode (trajectory s x)) (E (V s h)) at eqv
  rw [eqv] at dh
  have agree : EqOn (fun r => E (fderiv ℝ (trajectory r) x h))
      (fun r => E (V r h)) (Icc 0 (1/4)) := by
    intro r hr; change E (fderiv ℝ (trajectory r) x h) = E (V r h); rw [(dv r hr).fderiv]
  change HasDerivWithinAt _ (fderiv ℝ G (encode (trajectory s x)) (E (fderiv ℝ (trajectory s) x h))) _ _
  rw [(dv s hs).fderiv]
  exact dh.congr agree (agree hs)

end HopfSpec.VolumeFlow.Warm
