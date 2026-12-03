import RateEndpoints
import Round2qDataLastRow

noncomputable section
namespace HopfSpec.Round2sNodes
open MixedReport TransitionNodes RateEndpoints

abbrev QVec := Fin 4 → ℚ

def volBox := cell 25602130948505500349881429711860383358297462673610314153673495775918769222884976 80
def tempBox := cell 9683221204539823687079956712451356193866279588248931878725987839396058 70

set_option maxRecDepth 10000
theorem vol_mem : encloses volBox (zndVolume 0) := by
  let d : ℚ := 6636243161/15625000000
  let S := cell 65170511913287899230260854633907156611745582118057308861918309292978707709653052772991 86
  have hr := sqrtCheck_sound (I:=NonemptyInterval.pure d) (J:=S) (by decide +kernel)
    (show encloses (NonemptyInterval.pure d) (d:ℝ) from ⟨le_rfl,le_rfl⟩)
  have he : zndVolume 0 = (151869/125000-Real.sqrt (d:ℝ))/(11/5) := by
    norm_num [d,zndVolume,gammaG,freshEnergy,heat]
  rw [he]
  obtain ⟨hl,hu⟩ := hr
  norm_num [cell,S] at hl hu
  norm_num [encloses,volBox,cell]
  constructor <;> linarith only [hl,hu]

theorem temp_mem : encloses tempBox (zndTemperature 0) := by
  let c : ℚ := 50623/50000
  have h := boxMul_sound (boxMul_sound vol_mem (boxAdd_sound
    (show encloses (NonemptyInterval.pure c) (c:ℝ) from ⟨le_rfl,le_rfl⟩)
    (boxNeg_sound vol_mem)))
    (show encloses (NonemptyInterval.pure 5) (5:ℝ) from ⟨by norm_num,by norm_num⟩)
  have he : zndTemperature 0 = (zndVolume 0*((c:ℝ)+ -zndVolume 0))*(5:ℝ) := by
    unfold zndTemperature gammaG freshEnergy c; push_cast; ring
  rw [he]
  exact containedCheck_sound (by decide +kernel) h

theorem base_width :
    volBox.snd-volBox.fst ≤ 1/10^62 ∧ tempBox.snd-tempBox.fst ≤ 1/10^62 := by decide +kernel

def baseBox (k : Fin 4) : QInterval := ![volBox,tempBox,NonemptyInterval.pure 0,NonemptyInterval.pure 0] k
theorem base_mem (k : Fin 4) : encloses (baseBox k) (burntPoint k) := by
  fin_cases k
  · exact vol_mem
  · exact temp_mem
  · exact ⟨by norm_num [baseBox,burntPoint,encloses],by norm_num [baseBox,burntPoint,encloses]⟩
  · exact ⟨by norm_num [baseBox,burntPoint,encloses],by norm_num [baseBox,burntPoint,encloses]⟩

def sourceNode (j : Fin 4) : Fin 325 := ⟨320+j.val,by omega⟩
def targetNode (j : Fin 4) : Fin 325 := ⟨321+j.val,by omega⟩
def realVec (u : QVec) : ProfilePoint := fun k => (u k:ℝ)

/-- Both extremes of the absolute physical data must fit around the candidate value. -/
def fit (n : Fin 325) (u offset : QVec) (ε : ℚ) : Prop :=
  ∀ k, (baseBox k).snd + raw n k + offset k - ε ≤ u k ∧
    u k ≤ (baseBox k).fst + raw n k + offset k + ε

instance (n u g ε) : Decidable (fit n u g ε) := by unfold fit; infer_instance
def entryOK (j : Fin 4) (L : QVec) := fit (sourceNode j) L 0 (1/10^50)
def exitOKAt (j : Fin 4) (U : QVec) (ε : ℚ) := fit (targetNode j) U (LastRow.mid j) ε
abbrev exitOK (j : Fin 4) (U : QVec) := exitOKAt j U (1/10^20)
instance (j L) : Decidable (entryOK j L) := inferInstanceAs (Decidable (fit _ _ _ _))
instance (j U ε) : Decidable (exitOKAt j U ε) := inferInstanceAs (Decidable (fit _ _ _ _))

private theorem archive_zero (n : Fin 325) :
    nodes 0 (globalNode n) = center n := by
  ext k
  simp [nodes,displacement,TransitionMatching.archived_new]

private theorem fit_sound {n u g ε} (h : fit n u g ε) (k : Fin 4) :
    |realVec u k - (burntPoint+nodes 0 (globalNode n)) k - (g k:ℝ)| ≤ (ε:ℝ) := by
  rw [Pi.add_apply,archive_zero]
  change |(u k:ℝ)-(burntPoint k+(raw n k:ℝ))-(g k:ℝ)| ≤ (ε:ℝ)
  have v := base_mem k
  have a := (Rat.cast_le (K:=ℝ)).mpr (h k).1
  have b := (Rat.cast_le (K:=ℝ)).mpr (h k).2
  push_cast at a b
  apply abs_le.mpr
  constructor <;> linarith only [a,b,v.1,v.2]

theorem entry_sound {j L} (h : entryOK j L) :
    ‖realVec L-(burntPoint+nodes 0 (fourArc j).castSucc)‖ ≤ 1/10^50 := by
  have idx : globalNode (sourceNode j)=(fourArc j).castSucc := by
    apply Fin.ext; change 352+(320+j.val)=672+j.val; omega
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤1/10^50)).mpr
  intro k
  have hk := fit_sound h k
  simpa [idx,Pi.sub_apply,Real.norm_eq_abs] using hk

theorem exit_sound_at {j U ε} (h : exitOKAt j U ε) (k : Fin 4) :
    |realVec U k-(burntPoint+nodes 0 (fourArc j).succ) k-(LastRow.mid j k:ℝ)| ≤ (ε:ℝ) := by
  have idx : globalNode (targetNode j)=(fourArc j).succ := by
    apply Fin.ext; change 352+(321+j.val)=672+j.val+1; omega
  simpa only [idx] using fit_sound h k

theorem exit_sound {j U} (h : exitOK j U) (k : Fin 4) :
    |realVec U k-(burntPoint+nodes 0 (fourArc j).succ) k-(LastRow.mid j k:ℝ)| ≤ 1/10^20 := by
  simpa using exit_sound_at h k

#print axioms vol_mem
#print axioms temp_mem
#print axioms base_width
#print axioms entry_sound
#print axioms exit_sound
end HopfSpec.Round2sNodes
