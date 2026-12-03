import TransitionNodes
import BurntTightInputs
import HopfSpec.PhaseSection

noncomputable section
namespace HopfSpec.QuadraticZeroSection
open TransitionNodes
open private unitBox in BurntTightInputs.vol

def inBox (n : Fin 325) (x : ProfilePoint) : Prop := ‖x-center n‖ ≤ (radius n:ℝ)
def phaseResidual (x : ProfilePoint) : ℝ := (burntPoint+x) 0-marker

private theorem coord {n : Fin 325} {x : ProfilePoint} (hx : inBox n x) (j : Fin 4) :
    |x j-(raw n j:ℝ)| ≤ (radius n:ℝ) := (norm_le_pi_norm (x-center n) j).trans hx

set_option maxRecDepth 20000
set_option maxHeartbeats 4000000
private def n321 (i : Fin 321) : Fin 325 := ⟨i.val,by omega⟩
private def n320 (i : Fin 320) : Fin 325 := ⟨i.val,by omega⟩

private theorem chart_table : ∀ i : Fin 321, -(3/20:ℚ) ≤ raw (n321 i) 0-radius (n321 i) ∧
    -(7/10:ℚ) ≤ raw (n321 i) 1-radius (n321 i) := by decide +kernel
private theorem earlier_table : ∀ i : Fin 320, raw (n320 i) 0+radius (n320 i) ≤ 0 := by decide +kernel

/-- Covers every entrance and exit of the 256 quarter intervals ending at ξ=0,
    as well as all preceding transition nodes from global node 352. -/
theorem coordinate_patch (n : Fin 325) (hn : n.val≤320) {x : ProfilePoint} (hx : inBox n x) :
    (1/10:ℝ) ≤ (burntPoint+x) 0 ∧ 1/5 ≤ (burntPoint+x) 1-ignitionTemp := by
  have c := chart_table ⟨n.val,by omega⟩
  change -(3/20:ℚ) ≤ raw n 0-radius n ∧ -(7/10:ℚ) ≤ raw n 1-radius n at c
  have v := (Rat.cast_le (K:=ℝ)).mpr c.1
  have e := (Rat.cast_le (K:=ℝ)).mpr c.2
  norm_num only [Rat.cast_neg,Rat.cast_div,Rat.cast_ofNat,Rat.cast_sub,Rat.cast_one] at v e
  change _ ≤ zndVolume 0+x 0 ∧ _ ≤ zndTemperature 0+x 1-ignitionTemp
  unfold ignitionTemp
  constructor
  · linarith only [burntVolume_certified.1,v,(abs_le.mp (coord hx 0)).1]
  · linarith only [burntTemperature_certified.1,e,(abs_le.mp (coord hx 1)).1]

theorem earlier_boxes_below_section (n : Fin 325) (hn : n.val<320)
    {x : ProfilePoint} (hx : inBox n x) : phaseResidual x < -(37/100:ℝ) := by
  have h := earlier_table ⟨n.val,hn⟩
  change raw n 0+radius n ≤ 0 at h
  have v := (Rat.cast_le (K:=ℝ)).mpr h
  simp only [Rat.cast_zero,Rat.cast_add] at v
  change zndVolume 0+x 0-(zndVolume 0+1)/2 < _
  linarith only [v,(abs_le.mp (coord hx 0)).2,burntVolume_certified.2]

private theorem tightV :
    (256021309485055003498814297118:ℝ)/10^30 ≤ zndVolume 0 ∧
    zndVolume 0 ≤ (256021309485055003498814297119:ℝ)/10^30 := by
  have h := BurntTightInputs.volume_ok
  norm_num [encloses,BurntTightInputs.vol,unitBox] at h ⊢
  exact h

theorem end_center_phase :
    -(4/10^17:ℝ) < phaseResidual (center 320) ∧ phaseResidual (center 320) < -(3/10^17:ℝ) := by
  have arithmetic :
      (-(4/10^17):ℚ) < raw 320 0 + ((256021309485055003498814297118:ℚ)/10^30-1)/2 ∧
      raw 320 0 + ((256021309485055003498814297119:ℚ)/10^30-1)/2 < -(3/10^17:ℚ) := by decide +kernel
  have lo := (Rat.cast_lt (K:=ℝ)).mpr arithmetic.1
  have hi := (Rat.cast_lt (K:=ℝ)).mpr arithmetic.2
  simp only [Rat.cast_neg,Rat.cast_div,Rat.cast_add,Rat.cast_sub,Rat.cast_pow,Rat.cast_ofNat,
    Rat.cast_one] at lo hi
  change _ < zndVolume 0+(raw 320 0:ℝ)-(zndVolume 0+1)/2 ∧
    zndVolume 0+(raw 320 0:ℝ)-(zndVolume 0+1)/2 < _
  constructor <;> linarith only [lo,hi,tightV.1,tightV.2]

private theorem end_radius : (radius 320:ℝ) ≤ 101/10^12 := by
  have q : radius 320 ≤ (101:ℚ)/10^12 := by decide +kernel
  simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr q

theorem end_box_phase {x : ProfilePoint} (hx : inBox 320 x) : |phaseResidual x| ≤ (102/10^12:ℝ) := by
  have rel : phaseResidual x-phaseResidual (center 320) = x 0-(raw 320 0:ℝ) := by
    change (zndVolume 0+x 0-marker)-(zndVolume 0+(raw 320 0:ℝ)-marker)=_
    ring
  have h := (coord hx 0).trans end_radius
  rw [←rel,abs_le] at h
  rw [abs_le]
  constructor <;> linarith only [h.1,h.2,end_center_phase.1,end_center_phase.2]

theorem end_phase_box {x : ProfilePoint} (hx : inBox 320 x) : phaseBox (burntPoint+x) := by
  have tab : (371/1000:ℚ) ≤ raw 320 0 ∧ raw 320 0 ≤ 373/1000 ∧
      -(671/1000:ℚ) ≤ raw 320 1 ∧ raw 320 1 ≤ -(669/1000:ℚ) ∧
      (933/1000:ℚ) ≤ raw 320 2 ∧ raw 320 2 ≤ 935/1000 ∧
      (65/1000:ℚ) ≤ raw 320 3 ∧ raw 320 3 ≤ 66/1000 := by decide +kernel
  rcases tab with ⟨a,b,c,d,e,f,g,h⟩
  have ra := (Rat.cast_le (K:=ℝ)).mpr a
  have rb := (Rat.cast_le (K:=ℝ)).mpr b
  have rc := (Rat.cast_le (K:=ℝ)).mpr c
  have rd := (Rat.cast_le (K:=ℝ)).mpr d
  have re := (Rat.cast_le (K:=ℝ)).mpr e
  have rf := (Rat.cast_le (K:=ℝ)).mpr f
  have rg := (Rat.cast_le (K:=ℝ)).mpr g
  have rh := (Rat.cast_le (K:=ℝ)).mpr h
  simp only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at ra rb rc rd re rf rg rh
  have close j := abs_le.mp ((coord hx j).trans end_radius)
  change (62/100 ≤ zndVolume 0+x 0 ∧ zndVolume 0+x 0 ≤ 64/100) ∧
    (28/100 ≤ zndTemperature 0+x 1 ∧ zndTemperature 0+x 1 ≤ 32/100) ∧
    (90/100 ≤ (0:ℝ)+x 2 ∧ (0:ℝ)+x 2 ≤ 98/100) ∧
    (4/100 ≤ (0:ℝ)+x 3 ∧ (0:ℝ)+x 3 ≤ 9/100)
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩
  all_goals linarith only [ra,rb,rc,rd,re,rf,rg,rh,(close 0).1,(close 0).2,(close 1).1,
    (close 1).2,(close 2).1,(close 2).2,(close 3).1,(close 3).2,burntVolume_certified.1,
    burntVolume_certified.2,burntTemperature_certified.1,burntTemperature_certified.2]

theorem terminal_transversality {x : ProfilePoint} (hx : inBox 320 x) :
    3 ≤ baseField x 0 ∧ baseField x 0 ≤ 4 := by
  have h := phase_box_field (a:=leftParam) ⟨le_rfl,by norm_num [leftParam,rightParam]⟩ (end_phase_box hx)
  exact ⟨h.1,h.2.1⟩

theorem quarter_volume_counterexample : globalNode 318 = (670:Fin 677) ∧
    (burntPoint+center 318) 0 < (11/100:ℝ) := by
  refine ⟨by decide,?_⟩
  have t : raw 318 0 < -(149/1000:ℚ) := by decide +kernel
  have h := (Rat.cast_lt (K:=ℝ)).mpr t
  simp only [Rat.cast_neg,Rat.cast_div,Rat.cast_ofNat] at h
  change zndVolume 0+(raw 318 0:ℝ)<_
  linarith only [h,burntVolume_certified.2]

#print axioms coordinate_patch
#print axioms earlier_boxes_below_section
#print axioms end_center_phase
#print axioms end_box_phase
#print axioms end_phase_box
#print axioms terminal_transversality
#print axioms quarter_volume_counterexample
end HopfSpec.QuadraticZeroSection
