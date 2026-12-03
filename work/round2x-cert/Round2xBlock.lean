import Round2xLite2704
import Round2xLiteBridge

noncomputable section
open scoped BigOperators
set_option maxRecDepth 30000
set_option maxHeartbeats 2000000
namespace HopfSpec.MixedReport.FrozenRows.LiteBridge
open FrozenMatching LeftArc.WeightedBatch

private theorem raw2704 : LiteRows.packed2704=packedA[2704]! := by decide +kernel

private theorem five (a b c d e v w x y u M : ℤ)
    (ha : |a|≤M) (hb : |b|≤M) (hc : |c|≤M) (hd : |d|≤M) (he : |e|≤M) :
    |a*v+b*w+c*x+d*y-e*u|≤M*(|v|+|w|+|x|+|y|+|u|) := by
  have t := abs_add_le (a*v+b*w+c*x+d*y) (-(e*u))
  rw [←sub_eq_add_neg,abs_neg] at t
  have r := abs_add_le (a*v+b*w+c*x) (d*y)
  have s := abs_add_le (a*v+b*w) (c*x)
  have z := abs_add_le (a*v) (b*w)
  simp only [abs_mul] at t r s z
  simp only [mul_add]
  linarith only [t,r,s,z,mul_le_mul_of_nonneg_right ha (abs_nonneg v),
    mul_le_mul_of_nonneg_right hb (abs_nonneg w),mul_le_mul_of_nonneg_right hc (abs_nonneg x),
    mul_le_mul_of_nonneg_right hd (abs_nonneg y),mul_le_mul_of_nonneg_right he (abs_nonneg u)]

private theorem cap {p n : ℕ} {c : Fin 4} (lo : 0<n) (hi : n<672)
    (M : ℤ)
    (next : ∀ k : Fin 4, |LiteRows.atWord p (2+4*n+k.val)|≤M)
    (prev : |LiteRows.atWord p (2+4*(n-1)+c.val)|≤M) :
    |LiteRows.colTick p n c| ≤ M*(|LiteRows.atWord (LiteRows.blockWord n) c.val|+
        |LiteRows.atWord (LiteRows.blockWord n) (4+c.val)|+
        |LiteRows.atWord (LiteRows.blockWord n) (8+c.val)|+
        |LiteRows.atWord (LiteRows.blockWord n) (12+c.val)|+LiteRows.unit) := by
  unfold LiteRows.colTick
  simp only [if_pos (show n<676 by omega),if_pos lo,
    if_neg (show ¬(n=672 ∧ c=0) by omega),if_neg (show ¬(n=676 ∧ (c=2 ∨ c=3)) by omega),
    if_neg (show n≠0 by omega),add_zero]
  have v:=five _ _ _ _ _ (LiteRows.atWord (LiteRows.blockWord n) c.val)
    (LiteRows.atWord (LiteRows.blockWord n) (4+c.val)) (LiteRows.atWord (LiteRows.blockWord n) (8+c.val))
    (LiteRows.atWord (LiteRows.blockWord n) (12+c.val)) LiteRows.unit M
    (next 0) (next 1) (next 2) (next 3) prev
  simpa only [Fin.val_zero,Fin.val_one,Fin.reduceFinMk,add_zero,abs_of_nonneg (by decide : 0≤LiteRows.unit)] using v

private theorem ratio {a d : ℤ} (hd : 0<d) (h : |a| * 100000≤d) : |(a:ℚ)/(d:ℚ)|≤1/100000 := by
  have dpos : 0<(d:ℚ) := by exact_mod_cast hd
  rw [abs_div,abs_of_pos dpos,div_le_div_iff₀ dpos (by norm_num : (0:ℚ)<100000),one_mul,←Int.cast_abs]
  exact_mod_cast h

theorem block2704 (t c : Fin 4) :
    let j : Row:=⟨4*(600+t.val)+c.val,by omega⟩
    |coeff 2704 j|≤1/100000 := by
  let n:=600+t.val
  let j : Row:=⟨4*n+c.val,by dsimp [n]; omega⟩
  let p:=LiteRows.packed2704
  have get (a : ℕ) (ha : 2398≤a) (hb : a<2418) : |LiteRows.atWord p a|≤2^1023 := by
    let k : Fin 20:=⟨a-2398,by omega⟩
    have e:=LiteRows.envelope2704 k
    change ((LiteRows.atWord p (2398+(a-2398))).natAbs:ℤ)≤_ at e
    simpa only [Nat.add_sub_of_le ha,Int.natCast_natAbs] using e
  have v:=cap (p:=p) (n:=n) (c:=c) (by dsimp [n]; omega) (by dsimp [n]; omega)
    (2^1023) (fun k => get _ (by dsimp [n]; omega) (by dsimp [n]; omega))
    (get _ (by dsimp [n]; omega) (by dsimp [n]; omega))
  have f:=LiteRows.factors600 t c
  change _≤LiteRows.weight (2704/4)*LiteRows.unit^2 at f
  simp only [Nat.cast_add,Int.natCast_natAbs] at f
  have b: |LiteRows.colTick p n c| * |LiteRows.weight n| * 100000≤LiteRows.weight (2704/4)*LiteRows.unit^2 :=
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right v (abs_nonneg _)) (by norm_num)).trans f
  have eqn : Int.ofNat (Int.natAbs (0-LiteRows.colTick p n c*LiteRows.weight n))=LiteRows.ab p 2704 j.val := by
    have a : j.val/4=n := by dsimp [j]; omega
    have d : j.val%4=c.val := by dsimp [j]; omega
    have ne : 2704≠j.val := by dsimp [j,n]; omega
    simp only [LiteRows.ab,a,if_neg ne]
    rw [show (⟨j.val%4,Nat.mod_lt _ (by decide)⟩ : Fin 4)=c from Fin.ext d]
    rfl
  have nu : Int.ofNat (Int.natAbs (0-LiteRows.colTick p n c*LiteRows.weight n))=|IntCheck.numerator 2704 j| := (eqn.trans (ab_eq p 2704 j.val)).trans (by
    rw [show p=packedA[(2704:Row).val]! from raw2704]; exact RowKernel.ab_eq 2704 j)
  simp only [Int.ofNat_eq_coe,Int.natCast_natAbs,zero_sub,abs_neg,abs_mul] at nu
  rw [nu] at b
  change |IntCheck.numerator 2704 j| * 100000≤IntCheck.denominator 2704 at b
  change |coeff 2704 j|≤_
  rw [IntCheck.coeff_eq]
  exact ratio (IntCheck.denominator_pos _) b
end HopfSpec.MixedReport.FrozenRows.LiteBridge
