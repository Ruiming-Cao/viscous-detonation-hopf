from pathlib import Path
out=Path(__file__).resolve().parents[1]/"outputs"
pre="namespace HopfSpec.CoarseEulerData\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\n"
def write(n,s): (out/f"{n}.lean").write_text(s,encoding="utf8")
write("CoarseEulerLinkTest","import CoarseEulerFrozen\n"+pre+"""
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
""")
for g in range(10):
    text="import CoarseEulerLinkTest\n"+pre
    for i in range(8*g,min(8*g+8,77)):
        text+=f"theorem gg{i} : groupGood {i} := by decide +kernel\n"
    write(f"CoarseEulerLinkPart{g}",text+"end HopfSpec.CoarseEulerData\n")
text="".join(f"import CoarseEulerLinkPart{i}\n" for i in range(10))+pre
text+="private theorem group_good (g : Group) : groupGood g := by\n  fin_cases g\n"
text+="".join(f"  · exact gg{i}\n" for i in range(77))
text+="""
theorem steps_record (g : Group) (s : Fin (count g)) : steps (record g s.val)=count g := by
  have h := Bool.and_eq_true_iff.mp (at_of_allN (group_good g) s.isLt)
  exact of_decide_eq_true h.1
theorem chain (g : Group) (s : ℕ) (hs : s+1<count g) : enter (record g (s+1))=leave (record g s) := by
  have h := Bool.and_eq_true_iff.mp (at_of_allN (group_good g) (show s<count g by omega))
  have eqn : boxCode (record g (s+1)) 0 = boxCode (record g s) 2 := by
    simpa [not_le.mpr hs] using h.2
  exact congrArg decodeBox eqn
end HopfSpec.CoarseEulerData
"""
write("CoarseEulerLinks",text)
