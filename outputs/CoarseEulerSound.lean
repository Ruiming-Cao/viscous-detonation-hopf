import CoarseEulerArithmetic
import QuadraticMovingField
import LeftArcCalibrated

noncomputable section
open Set
namespace HopfSpec.CoarseEulerData
open private HopfSpec.BurntTightInputs.unitBox from BurntTightInputs
open private HopfSpec.scale_bounds from HopfSpec.IntervalBounds

def contains (p : Pair) (x : ℝ) := (p.1:ℝ) ≤ x*(S:ℝ) ∧ x*(S:ℝ) ≤ (p.2:ℝ)
def lo (b : ZBox) : ProfilePoint := fun j => (b j).1/(S:ℝ)
def hi (b : ZBox) : ProfilePoint := fun j => (b j).2/(S:ℝ)
private theorem spos : 0<(S:ℝ) := by norm_num [S]

theorem mem_box {b : ZBox} {x : ProfilePoint} :
    x∈Icc (lo b) (hi b) ↔ ∀i, contains (b i) (x i) := by
  constructor
  · intro h i
    exact ⟨(div_le_iff₀ spos).mp (h.1 i),(le_div_iff₀ spos).mp (h.2 i)⟩
  · intro h
    exact ⟨fun i=>(div_le_iff₀ spos).mpr (h i).1,fun i=>(le_div_iff₀ spos).mpr (h i).2⟩

theorem contains.trans {p q : Pair} {x : ℝ} (hp : contains p x) (hq : inside p q) : contains q x :=
  ⟨(by exact_mod_cast hq.1 : (q.1:ℝ)≤p.1).trans hp.1,hp.2.trans (by exact_mod_cast hq.2)⟩

theorem contains.plus {p q : Pair} {x y : ℝ} (hx : contains p x) (hy : contains q y) :
    contains (plus p q) (x+y) := by
  unfold contains CoarseEulerData.plus; push_cast
  rw [add_mul]; exact ⟨add_le_add hx.1 hy.1,add_le_add hx.2 hy.2⟩

theorem contains.minus {p q : Pair} {x y : ℝ} (hx : contains p x) (hy : contains q y) :
    contains (minus p q) (x-y) := by
  unfold contains CoarseEulerData.minus; push_cast
  rw [sub_mul]; exact ⟨sub_le_sub hx.1 hy.2,sub_le_sub hx.2 hy.1⟩

private theorem floor_mul (a b : ℤ) (hb : b≠0) : ((a/b:ℤ):ℝ)*(b:ℝ) ≤ (a:ℝ) := by
  exact_mod_cast Int.ediv_mul_le a hb

private theorem ceil_mul (a b : ℤ) (hb : b≠0) : (a:ℝ) ≤ (ceilDiv a b:ℝ)*(b:ℝ) := by
  have h := floor_mul (-a) b hb
  simp only [ceilDiv,Int.cast_neg] at h ⊢
  linarith only [h]

theorem contains.times {p q : Pair} {x y : ℝ} (hx : contains p x) (hy : contains q y) :
    contains (times p q) (x*y) := by
  have a := HopfSpec.scale_bounds (p.1:ℝ) hy.1 hy.2
  have b := HopfSpec.scale_bounds (p.2:ℝ) hy.1 hy.2
  have c := HopfSpec.scale_bounds (y*(S:ℝ)) hx.1 hx.2
  simp only [mul_comm (y*(S:ℝ))] at c
  have lower : (lowP p q:ℝ) ≤ (x*(S:ℝ))*(y*(S:ℝ)) := by
    unfold lowP; push_cast
    exact (le_min ((min_le_left _ _).trans a.1) ((min_le_right _ _).trans b.1)).trans c.1
  have upper : (x*(S:ℝ))*(y*(S:ℝ)) ≤ (highP p q:ℝ) := by
    unfold highP; push_cast
    exact c.2.trans (max_le (a.2.trans (le_max_left _ _)) (b.2.trans (le_max_right _ _)))
  have sn : S≠0 := by decide
  constructor
  · apply (le_of_mul_le_mul_right _ spos)
    convert (floor_mul _ _ sn).trans lower using 1; ring
  · apply (le_of_mul_le_mul_right _ spos)
    convert upper.trans (ceil_mul _ _ sn) using 1; ring

theorem contains.inverse {p : Pair} {x : ℝ} (hx : contains p x) (hp : 0<p.1) :
    contains (inverse p) x⁻¹ := by
  have a : 0<(p.1:ℝ) := by exact_mod_cast hp
  have xp : 0<x := (mul_pos_iff_of_pos_right spos).mp (a.trans_le hx.1)
  have b : 0<(p.2:ℝ) := (mul_pos xp spos).trans_le hx.2
  have b' : p.2≠0 := by exact_mod_cast b.ne'
  have f := floor_mul (S^2) p.2 b'
  have c := ceil_mul (S^2) p.1 hp.ne'
  push_cast at f c
  have lo : ((S^2/p.2:ℤ):ℝ) ≤ (S:ℝ)^2/(p.2:ℝ) := (le_div_iff₀ b).mpr f
  have hi : (S:ℝ)^2/(p.1:ℝ) ≤ (ceilDiv (S^2) p.1:ℝ) := (div_le_iff₀ a).mpr c
  have eqn : x⁻¹*(S:ℝ)*(x*S)=(S:ℝ)^2 := by
    calc _ = (x*x⁻¹)*(S:ℝ)^2 := by ring
         _ = _ := by rw [mul_inv_cancel₀ xp.ne',one_mul]
  constructor
  · apply lo.trans
    rw [div_le_iff₀ b]
    calc _ ≤ x⁻¹*S*(x*S) := by rw [eqn]
         _ ≤ _ := mul_le_mul_of_nonneg_left hx.2 (mul_nonneg (inv_nonneg.mpr xp.le) spos.le)
  · apply LE.le.trans _ hi
    rw [le_div_iff₀ a]
    calc _ ≤ x⁻¹*S*(x*S) := mul_le_mul_of_nonneg_left hx.1 (mul_nonneg (inv_nonneg.mpr xp.le) spos.le)
         _ ≤ _ := by rw [eqn]

theorem point_mem (x : ℤ) : contains (point x) ((x:ℝ)/S) := by
  simp [contains,point,div_mul_cancel₀ _ spos.ne']

private theorem contains.dpow {p : Pair} {x : ℝ} (hx : contains p x) :
    ∀ n, contains (doublePow p n) (x^(2^n)) := by
  intro n; induction n with
  | zero => simpa [doublePow] using hx
  | succ n ih => simpa only [doublePow,pow_succ 2 n,pow_mul,pow_two] using ih.times ih

theorem burn_sound {p : Pair} {x : ℝ} (hx : contains p x) (hp : 0<p.1)
    (ha : 0≤(powArg p).1) : contains (burnI p) (Real.exp (-leftParam*x⁻¹)) := by
  let a := powArg p
  let u := (5/128:ℝ)*x⁻¹
  have k : contains (point (5*S/128)) (5/128:ℝ) := by norm_num [contains,point,S]
  have au : contains a u := k.times (hx.inverse hp)
  let L : ℤ := max 0 (S-a.2)
  let H : ℤ := S+a.1
  have hp' : 0<H := add_pos_of_pos_of_nonneg (by decide : 0<S) ha
  have hpR : 0<(H:ℝ)/(S:ℝ) := div_pos (by exact_mod_cast hp') spos
  have L0 : 0≤(L:ℝ)/(S:ℝ) := div_nonneg (by exact_mod_cast (le_max_left 0 (S-a.2))) spos.le
  have L1 : (L:ℝ)/(S:ℝ) ≤ Real.exp (-u) := by
    apply (div_le_iff₀ spos).mpr
    dsimp only [L]
    push_cast
    apply max_le (mul_nonneg (Real.exp_pos _).le spos.le)
    have le := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-u)) spos.le
    linarith only [le,au.2]
  have H1 : (H:ℝ)/S ≤ Real.exp u := by
    apply LE.le.trans _ (Real.add_one_le_exp u)
    apply (div_le_iff₀ spos).mpr
    dsimp only [H]; push_cast
    linarith only [au.1]
  have U1 : Real.exp (-u) ≤ ((H:ℝ)/S)⁻¹ := by
    rw [Real.exp_neg]; exact inv_anti₀ hpR H1
  have eql : Real.exp (-leftParam*x⁻¹) = (Real.exp (-u))^(2^6) := by
    rw [←Real.exp_nat_mul]; congr 1; norm_num [u,leftParam]; ring
  rw [eql]
  have lower := (point_mem L).dpow 6
  have upper := ((point_mem H).inverse hp').dpow 6
  exact ⟨lower.1.trans (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ L0 L1 _) spos.le),
    (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Real.exp_pos _).le U1 _) spos.le).trans upper.2⟩

private theorem v_mem : contains V (zndVolume 0) := by
  have h := BurntTightInputs.volume_ok
  norm_num [encloses,BurntTightInputs.vol,HopfSpec.BurntTightInputs.unitBox] at h
  norm_num [V,contains,S]
  constructor <;> linarith only [h.1,h.2]

private theorem g_mem : contains G (zndTemperature 0-ignitionTemp) := by
  have h := BurntTightInputs.temperature_ok
  norm_num [encloses,BurntTightInputs.temp,HopfSpec.BurntTightInputs.unitBox] at h
  norm_num [G,contains,S,ignitionTemp]
  constructor <;> linarith only [h.1,h.2]

private theorem k_mem : contains K (rate leftParam) := by
  have h := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at h
  norm_num [K,contains,S]
  constructor <;> linarith only [h.1,h.2]

private theorem scalar (k : ℤ) : contains (point (k*S)) (k:ℝ) := by
  simp [contains,point]

private def P : Pair := (54799659528,54799659529)
private theorem p_mem : contains P (gammaG*freshEnergy) := by norm_num [contains,P,S,gammaG,freshEnergy]

private theorem a_mem : contains A MovingField.a00 := by
  have t := (scalar 20).times (((scalar 1).minus ((scalar 2).times v_mem)).plus p_mem)
  rw [show times (point (20*S)) (plus (minus (point (1*S)) (times (point (2*S)) V)) P)=A by decide +kernel] at t
  change contains A (20*(1-2*zndVolume 0+gammaG*freshEnergy))
  norm_num at t
  exact t

private theorem c_mem : contains C MovingField.a10 := by
  have t := (scalar 20).times (v_mem.times ((v_mem.minus (scalar 1)).minus p_mem))
  rw [show times (point (20*S)) (times V (minus (minus V (point (1*S))) P))=C by decide +kernel] at t
  convert t using 1
  unfold MovingField.a10; ring

private theorem d_mem : contains D MovingField.eg := by
  have m : contains (point (3*S/2)) (3/2:ℝ) := by norm_num [contains,point,S]
  have t := ((m.times v_mem).minus (scalar 1)).minus p_mem
  rw [show minus (minus (times (point (3*S/2)) V) (point (1*S))) P=D by decide +kernel] at t
  convert t using 1
  unfold MovingField.eg; ring

private theorem q_mem : contains Q heat := by norm_num [Q,contains,S,heat]

/-- Each slope component is enclosed throughout the physical rectangle. -/
theorem field_sound {b : ZBox} {w : ProfilePoint} (hw : w∈Icc (lo b) (hi b))
    (pv : 0<(plus V (b 0)).1) (pg : 0<(plus G (b 1)).1) (pa : 0≤(powArg (plus G (b 1))).1) :
    0<MovingChart.volume w ∧ 0<MovingChart.gap w ∧ MovingField.rhs w∈Icc (lo (fieldBox b)) (hi (fieldBox b)) := by
  have z := mem_box.mp hw
  have v := v_mem.plus (z 0)
  have g := g_mem.plus (z 1)
  have ge : zndTemperature 0-ignitionTemp+w 1=MovingChart.gap w := by unfold MovingChart.gap; ring
  rw [ge] at g
  have pos {p : Pair} {t : ℝ} (ht:contains p t) (hp:0<p.1) : 0<t :=
    (mul_pos_iff_of_pos_right spos).mp ((by exact_mod_cast hp : (0:ℝ)<p.1).trans_le ht.1)
  refine ⟨pos v pv,pos g pg,mem_box.mpr ?_⟩
  have bZ := burn_sound g pg pa
  have uu := (z 0).times (z 0)
  have ej := (z 1).plus (q_mem.times ((z 2).plus (z 3)))
  have dz := (scalar 20).times ((v.times v).times (z 3))
  have half : contains (point (S/2)) (1/2:ℝ) := by norm_num [contains,point,S]
  have f0 := ((a_mem.times (z 0)).minus ((scalar 4).times (z 1))).minus ((scalar 20).times uu)
  have f1 := ((c_mem.times (z 0)).minus ((scalar 20).times (v_mem.times ej))).plus
    ((scalar 20).times ((z 0).times (((d_mem.times (z 0)).minus ej).plus (half.times uu))))
  have f3 := (k_mem.times (bZ.times (z 2))).minus dz
  intro i
  fin_cases i
  · convert f0 using 1
    simp [MovingField.rhs]; ring
  · convert f1 using 1
    simp [MovingField.rhs,MovingField.energy]; ring
  · convert dz using 1
    simp [MovingField.rhs]; ring
  · convert f3 using 1
    simp [MovingField.rhs,MovingField.burn]; ring


private theorem facts {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y = true) :
    let h := S/(4*(n:ℤ))
    0<n ∧ h*(4*(n:ℤ))=S ∧ 0<(plus V (b 0)).1 ∧ 0<(plus G (b 1)).1 ∧
      0≤(powArg (plus G (b 1))).1 ∧
      ∀ j, inside (plus (x j) (times (0,h) (fieldBox b j))) (b j) ∧
          inside (plus (x j) (times (point h) (fieldBox b j))) (y j) ∧ inside (x j) (b j) :=
  of_decide_eq_true pass

theorem step_field {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y=true)
    {w : ProfilePoint} (hw : w∈Icc (lo b) (hi b)) : 0<MovingChart.volume w ∧
    0<MovingChart.gap w ∧ MovingField.rhs w∈Icc (lo (fieldBox b)) (hi (fieldBox b)) :=
  field_sound hw (facts pass).2.2.1 (facts pass).2.2.2.1 (facts pass).2.2.2.2.1

theorem step_entry {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y=true) :
    Icc (lo x) (hi x) ⊆ Icc (lo b) (hi b) :=
  fun _ h => mem_box.mpr (fun j=>(mem_box.mp h j).trans (((facts pass).2.2.2.2.2 j).2.2))

private theorem time_eq {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y=true) :
    ((S/(4*(n:ℤ)):ℤ):ℝ) = (1/(4*(n:ℝ)))*(S:ℝ) := by
  have nn : 0<(n:ℝ) := by exact_mod_cast (facts pass).1
  have eqn := congrArg ((↑) : ℤ→ℝ) (facts pass).2.1
  push_cast at eqn
  field_simp [nn.ne']; linarith only [eqn]

theorem step_tube {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y=true)
    {w f : ProfilePoint} (hw : w∈Icc (lo x) (hi x)) (hf : f∈Icc (lo (fieldBox b)) (hi (fieldBox b)))
    {t : ℝ} (ht : t∈Icc 0 (1/(4*(n:ℝ)))) : w+t • f ∈ Icc (lo b) (hi b) := by
  have tm : contains (0,S/(4*(n:ℤ))) t :=
    ⟨by simpa only [Int.cast_zero] using mul_nonneg ht.1 spos.le,
      (mul_le_mul_of_nonneg_right ht.2 spos.le).trans_eq (time_eq pass).symm⟩
  exact mem_box.mpr (fun j=>((mem_box.mp hw j).plus (tm.times (mem_box.mp hf j))).trans
    (((facts pass).2.2.2.2.2 j).1))

theorem step_exit {n : ℕ} {x b y : ZBox} (pass : stepPass n x b y=true)
    {w f : ProfilePoint} (hw : w∈Icc (lo x) (hi x)) (hf : f∈Icc (lo (fieldBox b)) (hi (fieldBox b))) :
    w+(1/(4*(n:ℝ))) • f ∈ Icc (lo y) (hi y) := by
  have tm : contains (point (S/(4*(n:ℤ)))) (1/(4*(n:ℝ))) :=
    ⟨(time_eq pass).le,(time_eq pass).symm.le⟩
  exact mem_box.mpr (fun j=>((mem_box.mp hw j).plus (tm.times (mem_box.mp hf j))).trans
    (((facts pass).2.2.2.2.2 j).2.1))

#print axioms burn_sound
#print axioms step_field
#print axioms step_entry
#print axioms step_tube
#print axioms step_exit
end HopfSpec.CoarseEulerData
