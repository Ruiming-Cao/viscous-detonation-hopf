import Round2hPhysicalStep
import Round2hTrace671

namespace HopfSpec.Round2hStrict671
open FrozenMatching Round2hTrace Round2hTaylor StrictTube
set_option maxRecDepth 32768
set_option maxHeartbeats 0
def tubeFirst : Array Nat := packed_f64_rows "../work/round2h-671-variation-first.bin" 32 360
def hull (a b : ℚ) : QInterval :=
  ⟨(min a b,max a b),(min_le_left a b).trans (le_max_left a b)⟩
def flatIndex : Index→Nat
  | .inl k => k.val
  | .inr (k,j) => 4+4*k.val+j.val
def stage (s : Fin 32) (phase k : Nat) : QInterval :=
  hull (endpointQ tangentRows s.val phase k 0) (endpointQ tangentRows s.val phase k 1)
def firstQ (s : Fin 32) (k side : Nat) : ℚ :=
  let word : Nat := (tubeFirst[s.val]! >>> (576*(2*k+side)))%2^576
  ((word:ℤ)-2^575:ℤ)/(2:ℚ)^512
def first (s : Fin 32) (k : Nat) : QInterval := hull (firstQ s k 0) (firstQ s k 1)

/-- Compare the two margins with the exact dyadic trace data; this is
    independent of all higher coefficients in any subsequently checked table. -/
def marginPass (s : Fin 32) (i : Index) : Bool := decide (
    (stage s 1 (flatIndex i)).fst <
      (stage s 0 (flatIndex i)).fst+min 0 (first s (flatIndex i)).fst ∧
    (stage s 0 (flatIndex i)).snd+max 0 (first s (flatIndex i)).snd <
      (stage s 1 (flatIndex i)).snd)

theorem all_margins (s : Fin 32) (i : Index) : marginPass s i=true := by
  fin_cases s <;> revert i <;> decide +kernel

/-- Any physical and tangent Taylor tables using these specific low-order
    cells satisfy the strict rectangle test used by actual_jet_endpoint. -/
theorem strict_check_of_cells (s : Fin 32) (a b : Table) (ad bd : Fin 4 → Table)
    (x0 : ∀ i, jetCell a ad 0 i=stage s 0 (flatIndex i))
    (b0 : ∀ i, jetCell b bd 0 i=stage s 1 (flatIndex i))
    (b1 : ∀ i, jetCell b bd 1 i=first s (flatIndex i)) :
    strictJetCheck a b ad bd=true := by
  apply decide_eq_true
  intro i
  rw [x0,b0,b1]
  exact of_decide_eq_true (all_margins s i)

def lowerMargin (s : Fin 32) (i : Index) : ℚ :=
  (stage s 0 (flatIndex i)).fst+min 0 (first s (flatIndex i)).fst-(stage s 1 (flatIndex i)).fst
def upperMargin (s : Fin 32) (i : Index) : ℚ :=
  (stage s 1 (flatIndex i)).snd-((stage s 0 (flatIndex i)).snd+max 0 (first s (flatIndex i)).snd)
def minMargin : ℚ :=
  765512380355103718584822127961189487406575/730750818665451459101842416358141509827966271488
def maxMargin : ℚ :=
  443164996280512391205731167483777492448497/2787593149816327892691964784081045188247552

theorem margin_extrema (s : Fin 32) (i : Index) :
    minMargin≤lowerMargin s i ∧ lowerMargin s i≤maxMargin ∧
    minMargin≤upperMargin s i ∧ upperMargin s i≤maxMargin := by
  fin_cases s <;> revert i <;> decide +kernel
theorem extrema_attained : lowerMargin 0 (.inr (2,2))=minMargin ∧
    lowerMargin 20 (.inr (0,0))=maxMargin ∧ 1/1000000<minMargin ∧ maxMargin<159/1000 := by
  decide +kernel

#print axioms all_margins
#print axioms strict_check_of_cells
#print axioms margin_extrema
#print axioms extrema_attained
end HopfSpec.Round2hStrict671
