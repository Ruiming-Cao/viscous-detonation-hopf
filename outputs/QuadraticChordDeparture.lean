import TransitionPhysicalBatch
import BurntTightInputs
import QuadraticTerminalIVP

noncomputable section
namespace HopfSpec.QuadraticChord
open Set TransitionNodes

def chord (t : ℝ) : ProfilePoint :=
  center 319+(4*t) • (center 320-center 319)

private theorem dataBounds :
    (1253/10000:ℝ) ≤ zndVolume 0+center 319 0 ∧ zndVolume 0+center 319 0 ≤ 1254/10000 ∧
    (4774/10000:ℝ) ≤ zndTemperature 0+center 319 1 ∧ zndTemperature 0+center 319 1 ≤ 4775/10000 ∧
    (5026/10000:ℝ) ≤ center 320 0-center 319 0 ∧ center 320 0-center 319 0 ≤ 5027/10000 ∧
    (-18/100:ℝ) ≤ center 320 1-center 319 1 ∧ center 320 1-center 319 1 ≤ 0 := by
  have h : (1253/10000:ℚ) ≤ BurntTightInputs.vol.fst+raw 319 0 ∧
      BurntTightInputs.vol.snd+raw 319 0 ≤ 1254/10000 ∧
      (4774/10000:ℚ) ≤ BurntTightInputs.temp.fst+raw 319 1 ∧
      BurntTightInputs.temp.snd+raw 319 1 ≤ 4775/10000 ∧
      (5026/10000:ℚ) ≤ raw 320 0-raw 319 0 ∧ raw 320 0-raw 319 0 ≤ 5027/10000 ∧
      (-18/100:ℚ) ≤ raw 320 1-raw 319 1 ∧ raw 320 1-raw 319 1 ≤ 0 := by decide +kernel
  rcases h with ⟨a,b,d,e,f,g,h,i⟩
  have castBound {x y : ℚ} (p : x≤y) : (x:ℝ)≤(y:ℝ) := Rat.cast_le.mpr p
  have a' := castBound a
  have b' := castBound b
  have d' := castBound d
  have e' := castBound e
  have f' := castBound f
  have g' := castBound g
  have h' := castBound h
  have i' := castBound i
  push_cast at a' b' d' e' f' g' h' i'
  unfold TransitionNodes.center
  exact ⟨by linarith only [a',BurntTightInputs.volume_ok.1],
    by linarith only [b',BurntTightInputs.volume_ok.2],
    by linarith only [d',BurntTightInputs.temperature_ok.1],
    by linarith only [e',BurntTightInputs.temperature_ok.2],f',g',h',i'⟩

private theorem volume_speed {t : ℝ} (ht : t∈Icc (0:ℝ) (1/64)) {y : ProfilePoint}
    (hc : ‖y-chord t‖ ≤ 1/100) : ‖baseField y 0‖ ≤ 6/5 := by
  rcases dataBounds with ⟨a,b,e,f,dv₀,dv₁,de₀,de₁⟩
  have near (j : Fin 4) : |y j-(center 319 j+(4*t)*(center 320 j-center 319 j))| ≤ 1/100 :=
    (norm_le_pi_norm (y-chord t) j).trans hc
  let v := zndVolume 0+y 0
  let E := zndTemperature 0+y 1
  have hv : (115/1000:ℝ) ≤ v ∧ v≤167/1000 := by
    have prod := mul_le_mul ht.2 dv₁ (by linarith only [dv₀]) (by norm_num)
    dsimp only [v]
    constructor <;> linarith only [prod,mul_nonneg ht.1 (by linarith only [dv₀] : 0≤center 320 0-center 319 0),
      a,b,(abs_le.mp (near 0)).1,(abs_le.mp (near 0)).2]
  have he : (456/1000:ℝ) ≤ E ∧ E≤488/1000 := by
    have prod := mul_le_mul ht.2 (neg_le_neg de₀) (neg_nonneg.mpr de₁) (by norm_num)
    dsimp only [E]
    constructor <;> linarith only [prod,mul_nonpos_of_nonneg_of_nonpos ht.1 de₁,
      e,f,(abs_le.mp (near 1)).1,(abs_le.mp (near 1)).2]
  have vpos : 0<(burntPoint+y) 0 := lt_of_lt_of_le (by norm_num : (0:ℝ)<115/1000) hv.1
  rw [baseField,profileField_eq_components leftParam vpos.ne']
  change |-(v*(v-1)+(1/5)*(E-(623/10000)*v))/(1/20)| ≤ 6/5
  have above := mul_le_mul hv.2 (sub_le_sub_left hv.1 (1+623/50000))
    (by linarith only [hv.2]) (by norm_num)
  have below := mul_le_mul hv.1 (sub_le_sub_left hv.2 (1+623/50000))
    (by norm_num : (0:ℝ) ≤ 1+623/50000-167/1000) ((by norm_num : (0:ℝ)≤115/1000).trans hv.1)
  apply abs_le.mpr
  constructor <;> nlinarith only [above,below,he.1,he.2]

/-- Even an exact IVP started at the last archived entrance must leave the
    radius-0.01 chord tube within the first sixteenth of that quarter step. -/
theorem last_chord_departure {u : ℝ → ProfilePoint} (init : u 0=center 319)
    (ode : solvesOn (fun _ => baseField) u 0 (1/64)) :
    ∃ t∈Icc (0:ℝ) (1/64), 1/100 < ‖u t-chord t‖ := by
  by_contra! stay
  have ds t (ht : t∈Icc (0:ℝ) (1/64)) :
      HasDerivWithinAt (fun s => u s 0) (baseField (u t) 0) (Icc 0 (1/64)) t :=
    hasDerivWithinAt_pi.mp (ode t ht) 0
  have h0 : (0:ℝ) ∈ Icc 0 (1/64) := ⟨le_rfl,by norm_num⟩
  have ht : (1/64:ℝ) ∈ Icc 0 (1/64) := ⟨by norm_num,le_rfl⟩
  have m := (convex_Icc (0:ℝ) (1/64)).norm_image_sub_le_of_norm_hasDerivWithin_le ds
    (fun t h => volume_speed h (stay t h)) h0 ht
  rw [sub_zero,init,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg ht.1] at m
  have close : |u (1/64) 0-(center 319 0+(4*(1/64:ℝ))*(center 320 0-center 319 0))| ≤ 1/100 :=
    (norm_le_pi_norm (u (1/64)-chord (1/64)) 0).trans (stay _ ht)
  linarith only [(abs_le.mp close).1,(abs_le.mp m).2,dataBounds.2.2.2.2.1]

theorem exists_departing_solution :
    ∃ u : ℝ → ProfilePoint, u 0=center 319 ∧ solvesOn (fun _ => baseField) u 0 (1/64) ∧
      ∃ t∈Icc (0:ℝ) (1/64), 1/100 < ‖u t-chord t‖ := by
  obtain ⟨u,hu,ode,_⟩ := QuadraticTerminal.last_arc_local_solution
  exact ⟨u,hu,ode,last_chord_departure hu ode⟩

#print axioms last_chord_departure
#print axioms exists_departing_solution
end HopfSpec.QuadraticChord
