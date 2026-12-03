import Round2iReportTransfer
import Round2hRemaining

namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching

/-- Reports from the cheaper substep counts and Taylor orders chosen per physical quarter. -/
def centerWords : Array Nat := decimal_report "../work/round2i-lower-budget/selected-center.txt" 4
def variationWords : Array Nat := decimal_report "../work/round2i-lower-budget/selected-variation.txt" 16
def central (i : Fin 256) (k : Fin 4) (hi : Bool) := QuadraticReport.endpoint centerWords i k.val hi
def tangent (i : Fin 256) (k j : Fin 4) (hi : Bool) :=
  QuadraticReport.endpoint variationWords i (4*k.val+j.val) hi
def centerFactor : ℚ := 101/100
def derivativeFactor : ℚ := 6/5

def fits (i : Fin 256) (k : Fin 4) : Prop :=
  -(centerFactor*QuadraticReport.capQ 0 i k) ≤ central i k false ∧
  central i k true ≤ centerFactor*QuadraticReport.capQ 0 i k ∧
  (∑ j, max (-(tangent i k j false)) (tangent i k j true))*nodeWeight (src i) ≤
    derivativeFactor*QuadraticReport.capQ 1 i k

instance (i k) : Decidable (fits i k) := by unfold fits; infer_instance

private def index (g : Fin 32) (s : Fin 8) : Fin 256 :=
  ⟨8*g.val+s.val,by have := g.isLt; have := s.isLt; omega⟩
set_option maxRecDepth 32768
set_option maxHeartbeats 0

/-- All 1024 center cells and all 1024 weighted Jacobian rows. The first 48
    and the last quarter were copied verbatim from the earlier reports. -/
theorem fits_all (i : Fin 256) (k : Fin 4) : fits i k := by
  suffices aux : ∀ g : Fin 32, ∀ s : Fin 8, ∀ k : Fin 4, fits (index g s) k by
    let g : Fin 32 := ⟨i.val/8,by have := i.isLt; omega⟩
    let s : Fin 8 := ⟨i.val%8,by omega⟩
    have e : index g s=i := Fin.ext (by change 8*(i.val/8)+i.val%8=i.val; omega)
    exact e ▸ aux g s k
  intro g
  fin_cases g <;> decide +kernel

theorem terminal_same :
    (∀ k, central 255 k false=QuadraticReport.cLo 255 k ∧ central 255 k true=QuadraticReport.cHi 255 k) ∧
    ∀ k j,tangent 255 k j false=QuadraticReport.vLo 255 k j ∧ tangent 255 k j true=QuadraticReport.vHi 255 k j := by
  decide +kernel

#print axioms fits_all
#print axioms terminal_same
end HopfSpec.MixedReport
