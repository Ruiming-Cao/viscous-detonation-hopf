import Round2iFast
import Round2iArcData
namespace HopfSpec.Round2iArc
open Round2iFast Round2hTaylor Round2hTaylor.FractionBox
set_option exponentiation.threshold 1024
def icell (s : Fin 32) (b : Fin 2) (t k n : ℕ) : FractionBox :=
  let l := tick s b t k n 0
  let h := tick s b t k n 1
  ⟨min l h,max l h,2^320,by decide,(min_le_left _ _).trans (le_max_left _ _)⟩
@[simp] theorem icell_view (s b t k n) : (icell s b t k n).view=cell s b t k n := by
  apply NonemptyInterval.ext
  simp [icell,FractionBox.view,cell,Round2hStrict671.hull,min_div_div_right (by positivity : (0:ℚ)≤2^320),
    max_div_div_right (by positivity : (0:ℚ)≤2^320)]
  norm_num

def fast (s : Fin 32) (b : Fin 2) (t : ℕ) : FT :=
  ⟨fun k n=>icell s b t k.val n,icell s b t 4,icell s b t 5⟩
theorem base_view (s b) : (fast s b 0).view=table s b := by simp only [fast,FT.view,table,icell_view]
theorem dir_view (s b) (j : Fin 4) : (fast s b (j.val+1)).view=dir s b j := by simp only [fast,FT.view,dir,icell_view]

def passBase (s : Fin 32) (b : Fin 2) (n : ℕ) := baseStep physical (fast s b 0) (1/128) n
def passDir (s : Fin 32) (b : Fin 2) (j : Fin 4) (n : ℕ) :=
  tangentStep physical (fast s b 0) (fast s b (j.val+1)) (1/128) n
theorem passBase_eq (s b n) : passBase s b n = Round2hTaylor.stepCheck physical (table s b) (1/128) n := by
  rw [passBase,baseStep_view,base_view]
theorem passDir_eq (s b j n) : passDir s b j n = dirStepCheck physical (table s b) (dir s b j) (1/128) n := by
  rw [passDir,tangentStep_view,base_view,dir_view]

theorem assemble {s : Fin 32} {b : Fin 2} {N : ℕ}
    (baseInit : initialCheck physical (table s b) 16 64=true)
    (bc : ∀ n : Fin N, passBase s b n.val = true)
    (direction : ∀ j, dirInitialCheck (table s b) (dir s b j)=true ∧
        ∀ n : Fin N,passDir s b j n.val=true) :
    dualCheck physical (table s b) (dir s b) (1/128) 16 64 N = true := by
  simp only [dualCheck,Round2hTaylor.check,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨⟨baseInit,fun n=>(passBase_eq ..).symm ▸ bc n⟩,fun j=>⟨(direction j).1,
      fun n=>(passDir_eq ..).symm ▸ (direction j).2 n⟩⟩
#print axioms assemble
end HopfSpec.Round2iArc
