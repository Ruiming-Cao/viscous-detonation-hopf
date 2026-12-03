import Round2vColdBounds
import Round2vDissipation

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes

def state (x : ProfilePoint) (s : ℝ) := encode (trajectory s x)
def tangent (x h : ProfilePoint) (s : ℝ) := E (variationColumn x h s)

private theorem ini_state (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ)) :
    state x 0=encode x := congrArg encode (last_four_valid (arc i) hx).1

private theorem ini_tangent (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ)) (h : ProfilePoint) :
    tangent x h 0=E h := by rw [tangent,(variation_column_ode (arc i) hx h).1]

theorem flow_nonexp (i : Fin 2) {x y : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    (hy : ‖y-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖state x t-state y t‖≤‖encode x-encode y‖ := by
  have h:=shifted_error_bound (K:=20) (ε:=0)
    (d:=fun s => state x s-state y s)
    (fun s hs => (encoded_state i hx s hs).sub (encoded_state i hy s hs))
    (show ‖state x 0-state y 0‖≤‖encode x-encode y‖ by rw [ini_state i hx,ini_state i hy])
    (fun s hs => by
      simpa only [add_zero] using (shift_lip (last_two_window i hx (Ico_subset_Icc_self hs))
        (last_two_window i hy (Ico_subset_Icc_self hs)))) ht
  simpa only [mul_zero,add_zero] using h

theorem tangent_nonexp (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ)) (h : ProfilePoint)
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖tangent x h t‖≤‖E h‖ := by
  have v:=shifted_error_bound (K:=20) (ε:=0) (d:=tangent x h)
    (encoded_tangent i hx h)
    (show ‖tangent x h 0‖≤‖E h‖ by rw [ini_tangent i hx h])
    (fun s hs => by
      simpa only [add_zero] using (shift_bound (last_two_window i hx (Ico_subset_Icc_self hs)) (tangent x h s))) ht
  simpa only [mul_zero,add_zero] using v

theorem tangent_difference (i : Fin 2) {x y : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    (hy : ‖y-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    (h : ProfilePoint) {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖tangent x h t-tangent y h t‖≤100*t*‖encode x-encode y‖*‖E h‖ := by
  let J (v : ProfilePoint) (s : ℝ) := fderiv ℝ F (state v s)
  have bd (s : ℝ) (hs : s∈Ico 0 (1/4:ℝ)) :
      ‖(J x s (tangent x h s)-J y s (tangent y h s))+(20:ℝ) • (tangent x h s-tangent y h s)‖ ≤
        20*‖tangent x h s-tangent y h s‖+100*‖encode x-encode y‖*‖E h‖ := by
    have st:=Ico_subset_Icc_self hs
    let u:=tangent x h s
    let v:=tangent y h s
    have split : (J x s u-J y s v)+(20:ℝ) • (u-v)=
        (J x s (u-v)+(20:ℝ) • (u-v))+(J x s v-J y s v) := by rw [map_sub]; abel
    rw [split]
    apply (norm_add_le ..).trans
    apply add_le_add (shift_bound (last_two_window i hx st) (u-v))
    apply (jac_lip (last_two_window i hx st) (last_two_window i hy st) v).trans
    apply mul_le_mul
    · exact mul_le_mul_of_nonneg_left (flow_nonexp i hx hy st) (by norm_num)
    · exact tangent_nonexp i hy h st
    · exact norm_nonneg _
    · positivity
  have r:=shifted_error_bound (K:=20) (δ:=0)
    (d:=fun s => tangent x h s-tangent y h s)
    (d':=fun s => J x s (tangent x h s)-J y s (tangent y h s))
    (fun s hs => (encoded_tangent i hx h s hs).sub (encoded_tangent i hy h s hs))
    (by change ‖tangent x h 0-tangent y h 0‖≤0; rw [ini_tangent i hx h,ini_tangent i hy h,sub_self,norm_zero])
    bd ht
  simpa only [sub_zero,zero_add,mul_assoc,mul_left_comm,mul_comm] using r

#print axioms flow_nonexp
#print axioms tangent_nonexp
#print axioms tangent_difference
end HopfSpec.VolumeFlow.Cold
