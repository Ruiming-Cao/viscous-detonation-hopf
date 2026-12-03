import MatchingRawCostBridge

noncomputable section
namespace HopfSpec.FrozenMatching

def leftTicks (q : Fin 2708) : Prop :=
  absTicks (wordAt q 0) ≤ (28*10^34)*weightTicks q ∧
  absTicks (wordAt q 1) ≤ (2*10^35)*weightTicks q

instance (q : Fin 2708) : Decidable (leftTicks q) := by unfold leftTicks; infer_instance

def leftGroupRow (g : Fin 43) (t : Fin 64) : Fin 2708 :=
  ⟨(64*g.val+t.val)%2708,Nat.mod_lt _ (by decide)⟩

/-- Absolute amplification of the two left matching equations in every weighted output row. -/
theorem left_ticks_sound (q : Fin 2708) (h : leftTicks q) :
    |(entry q 0 : ℝ)| ≤ (28*10^34)*(rowWeight q : ℝ) ∧
    |(entry q 1 : ℝ)| ≤ (2*10^35)*(rowWeight q : ℝ) := by
  have bound (j : Fin 2708) (a : ℕ) (h : absTicks (wordAt q j) ≤ a*weightTicks q) :
      |(entry q j : ℝ)| ≤ (a:ℝ)*(rowWeight q:ℝ) := by
    rw [abs_entry_real,real_rowWeight,←mul_div_assoc]
    exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)
  constructor
  · exact_mod_cast bound 0 (28*10^34) h.1
  · exact_mod_cast bound 1 (2*10^35) h.2


#print axioms left_ticks_sound
end HopfSpec.FrozenMatching
