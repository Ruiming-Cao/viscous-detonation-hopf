import CoarseEulerFrozen
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0

def allN (p : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => allN p n && p n
theorem at_of_allN {p : Nat → Bool} {n : Nat} (h : allN p n=true) {s : Nat} (hs : s<n) : p s=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    have h' := Bool.and_eq_true_iff.mp h
    by_cases h₀ : s<n
    · exact ih h'.1 h₀
    · have : s=n := by omega
      simpa [this] using h'.2
def linkTest (g : Group) (s : Nat) := decide (steps (record g s)=count g) &&
    (decide (s+1≥count g) || decide (boxCode (record g (s+1)) 0=boxCode (record g s) 2))
def groupGood (g : Group) := allN (linkTest g) (count g)=true
instance (g : Group) : Decidable (groupGood g) := inferInstanceAs (Decidable (_=true))
theorem count_pos : ∀ g : Group, 0<count g := by decide +kernel
end HopfSpec.CoarseEulerData
