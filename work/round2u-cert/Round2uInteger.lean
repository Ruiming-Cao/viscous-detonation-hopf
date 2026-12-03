import Round2uFrozenCoeff
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.IntCheck
open FrozenMatching LeftArc.WeightedBatch LeftFrame
set_option exponentiation.threshold 1100

def D : ℤ := 2^1074
def ticks (w : ℕ) : ℤ := if w < 2^63 then (absTicks w : ℤ) else -(absTicks w : ℤ)
def shiftWord (p k : ℕ) : ℕ := (p >>> (64*k)) % 2^64
def ai (q j : Row) := ticks (wordAt q j)
def wi (i : Fin 677) := ticks packedWeights[i.val]!
def bi (s : Fin 676) (k c : Fin 4) : ℤ :=
  let p := if s.val<352 then MatchingTrialBlocks.bits[s.val]! else TransitionNodes.blockWords[s.val-352]!
  ticks (shiftWord p (4*k.val+c.val))
def li (i : Fin 2) (k : Fin 4) : ℤ := (frozenLeftCoeff i k * (D:ℚ)).num

private theorem posD : 0 < (D:ℚ) := by norm_num [D]
theorem word_eq (w : ℕ) : rationalWord w = (ticks w:ℚ)/(D:ℚ) := by
  unfold rationalWord ticks
  split
  · simp only [if_pos ‹_›,D,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat]
  · simp only [if_neg ‹_›,D,Int.cast_neg,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat,neg_div]
theorem block_eq (s : Fin 676) (k c : Fin 4) : block s k c = (bi s k c:ℚ)/(D:ℚ) := by
  by_cases h : s.val<352
  · simpa [block,bi,h,MatchingTrialBlocks.entry,shiftWord] using word_eq (shiftWord MatchingTrialBlocks.bits[s.val]! (4*k.val+c.val))
  · simpa [block,bi,h,TransitionNodes.rawBlock,shiftWord] using word_eq (shiftWord TransitionNodes.blockWords[s.val-352]! (4*k.val+c.val))
theorem left_eq : ∀ i c, frozenLeftCoeff i c = (li i c:ℚ)/(D:ℚ) := by decide +kernel
theorem entry_eq (q j : Row) : entry q j = (ai q j:ℚ)/(D:ℚ) := word_eq _
theorem weight_eq (i : Fin 677) : nodeWeight i = (wi i:ℚ)/(D:ℚ) := word_eq _

def src (q : Row) (s : Fin 676) (c : Fin 4) : ℤ :=
  ai q (segmentRow s 0)*bi s 0 c + ai q (segmentRow s 1)*bi s 1 c +
  ai q (segmentRow s 2)*bi s 2 c + ai q (segmentRow s 3)*bi s 3 c
def colI (q : Row) (n : Fin 677) (c : Fin 4) : ℤ :=
  (if h : n.val<676 then src q ⟨n.val,h⟩ c else 0) -
  (if h : 0<n.val then ai q (segmentRow ⟨n.val-1,by omega⟩ c)*D else 0) +
  ((if n=672 ∧ c=0 then ai q 2706*D else 0) +
   (if n=676 ∧ (c=2 ∨ c=3) then ai q 2707*D else 0)) +
  (if n=0 then ai q 0*li 0 c + ai q 1*li 1 c else 0)
def denominator (q : Row) : ℤ := wi (node q)*D^2
def numerator (q j : Row) : ℤ :=
  (if q=j then denominator q else 0) - colI q (node j) (axis j)*wi (node j)
private theorem src_eq (q s c) : srcCoeff q s c = (src q s c:ℚ)/(D:ℚ)^2 := by
  simp only [srcCoeff,Fin.sum_univ_four,entry_eq,block_eq,src,Int.cast_add,Int.cast_mul]
  ring
private def cv (v : ℤ) : ℚ := (v:ℚ)/(D:ℚ)^2
private theorem cv_add (a b : ℤ) : cv (a+b) = cv a + cv b := by simp only [cv,Int.cast_add,add_div]
private theorem cv_sub (a b : ℤ) : cv (a-b) = cv a - cv b := by simp only [cv,Int.cast_sub,sub_div]
private theorem cv_zero : cv 0 = 0 := by simp [cv]
private theorem cv_if (P : Prop) [Decidable P] (a b : ℤ) :
    cv (if P then a else b) = if P then cv a else cv b := by split <;> rfl
private theorem cv_dif (P : Prop) [Decidable P] (a : P → ℤ) (b : ¬P → ℤ) :
    cv (if h:P then a h else b h) = if h:P then cv (a h) else cv (b h) := by split <;> rfl
private theorem cv_entry (q j : Row) : cv (ai q j * D) = entry q j := by
  rw [entry_eq]; simp only [cv,Int.cast_mul]; field_simp [posD.ne']; ring
private theorem cv_left (q j : Row) (i c) : cv (ai q j * li i c) = entry q j * frozenLeftCoeff i c := by
  rw [entry_eq,left_eq]; simp only [cv,Int.cast_mul]; ring
private theorem col_eq (q n c) : col q n c = (colI q n c:ℚ)/(D:ℚ)^2 := by
  change col q n c = cv (colI q n c)
  have hs (s : Fin 676) : cv (src q s c) = srcCoeff q s c := (src_eq q s c).symm
  simp only [col,colI,right,left,cv_add,cv_sub,cv_if,cv_dif,cv_zero,cv_entry,cv_left,hs]
theorem denominator_pos (q : Row) : 0 < denominator q := by
  have h := nodeWeight_pos (node q)
  rw [weight_eq] at h
  have hw : (0:ℚ) < wi (node q) := (div_pos_iff_of_pos_right posD).mp h
  have hw' : 0 < wi (node q) := by exact_mod_cast hw
  exact mul_pos hw' (by norm_num [D])
theorem coeff_eq (q j : Row) : coeff q j = (numerator q j:ℚ)/(denominator q:ℚ) := by
  have hw : (wi (node q):ℚ) ≠ 0 := by
    have hh := nodeWeight_pos (node q)
    rw [weight_eq] at hh
    exact ((div_pos_iff_of_pos_right posD).mp hh).ne'
  change (if q=j then 1 else 0) - col q (node j) (axis j)*nodeWeight (node j)/nodeWeight (node q) = _
  rw [col_eq,weight_eq,weight_eq]
  simp only [numerator,denominator,Int.cast_sub,Int.cast_ite,Int.cast_zero,Int.cast_mul,Int.cast_pow]
  split_ifs <;> field_simp [posD.ne',hw] <;> ring

/-- Exact rational row sum, using only signed integers until the last division. -/
theorem row_of_ticks (q : Row) (h : (∑ j : Row, |numerator q j|)*10^11 ≤ 8*denominator q) :
    (∑ j : Row, |coeff q j|) ≤ 8/10^11 := by
  have hp : (0:ℚ)<denominator q := by exact_mod_cast denominator_pos q
  simp_rw [coeff_eq,abs_div,abs_of_pos hp,←Int.cast_abs]
  rw [←Finset.sum_div,div_le_iff₀ hp]
  have hq : (∑ j : Row, ((|numerator q j|:ℤ):ℚ))*10^11 ≤ 8*(denominator q:ℚ) := by exact_mod_cast h
  linarith only [hq]
end HopfSpec.MixedReport.FrozenRows.IntCheck
