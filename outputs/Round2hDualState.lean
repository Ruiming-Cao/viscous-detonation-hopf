import Round2hDualBoxes

open scoped BigOperators
namespace HopfSpec.Round2hTaylor
open MovingTaylor
open private Ops Ops.mk Ops.add Ops.sub Ops.scale Ops.mul Ops.const dual seriesOps evaluate from QuadraticTaylorVariation

abbrev JetBox := Series × Series
private abbrev J := Sequence × Sequence

private def core {A S : Type} (add sub mul : A→A→A) (scale : S→A→A)
    (a00 a10 eg q twoV twentyV four twenty half rate : S) (vSq : A)
    (x : Fin 4→A) (b : A) : Fin 4→A :=
  let u := x 0
  let e := x 1
  let z := x 2
  let j := x 3
  let sq := mul u u
  let v2 := add (add sq (scale twoV u)) vSq
  let qz := scale q (add z j)
  let en := add (sub (sub (scale eg u) e) qz) (scale half sq)
  let dz := scale twenty (mul v2 j)
  ![sub (sub (scale a00 u) (scale four e)) (scale twenty sq),
    add (sub (scale a10 u) (scale twentyV (add e qz))) (scale twenty (mul u en)),
    dz,sub (scale rate (mul b z)) dz]

private def ja (x y : JetBox) : JetBox :=
  (fun n=>boxAdd (x.1 n) (y.1 n),fun n=>boxAdd (x.2 n) (y.2 n))
private def js (x y : JetBox) : JetBox :=
  (fun n=>sub (x.1 n) (y.1 n),fun n=>sub (x.2 n) (y.2 n))
private def jc (s : QInterval) (x : JetBox) : JetBox :=
  (fun n=>boxMul s (x.1 n),fun n=>boxMul s (x.2 n))
private def jm (x y : JetBox) : JetBox :=
  (conv x.1 y.1,fun n=>sums (fun k=>boxAdd (boxMul (x.2 k) (y.1 (n-k)))
    (boxMul (x.1 k) (y.2 (n-k)))) (n+1))

/-- The directional part of the C++ jet right-hand side. The product adds both
Leibniz terms inside its ascending convolution loop. -/
def dirRhs (p : Parameters) (x w : Fin 4→Series) (b db : Series) (n : ℕ) (i : Fin 4) : QInterval :=
  let vSq : JetBox := (fun k=>if k=0 then boxMul p.vol p.vol else point 0,fun _=>point 0)
  ((core ja js jm jc p.a00 p.a10 p.eg p.heat (boxMul (point 2) p.vol)
    (boxMul (point 20) p.vol) (point 4) (point 20) (point (1/2)) p.rate vSq
    (fun k=>(x k,w k)) (b,db)) i).2 n

private abbrev op := dual seriesOps
private def Rel (N : ℕ) (U : JetBox) (u : J) : Prop :=
  ∀ n≤N, encloses (U.1 n) (u.1 n) ∧ encloses (U.2 n) (u.2 n)

private theorem rel_add {N U V u v} (a : Rel N U u) (b : Rel N V v) :
    Rel N (ja U V) (Ops.add op u v) := fun n hn=>
  ⟨boxAdd_sound (a n hn).1 (b n hn).1,boxAdd_sound (a n hn).2 (b n hn).2⟩

private theorem rel_sub {N U V u v} (a : Rel N U u) (b : Rel N V v) :
    Rel N (js U V) (Ops.sub op u v) := fun n hn=>
  ⟨sub_ok (a n hn).1 (b n hn).1,sub_ok (a n hn).2 (b n hn).2⟩

private theorem rel_scale {N B c U u} (hc : encloses B c) (a : Rel N U u) :
    Rel N (jc B U) (Ops.scale op c u) := fun n hn=>
  ⟨boxMul_sound hc (a n hn).1, boxMul_sound hc (a n hn).2⟩

private theorem rel_mul {N U V u v} (a : Rel N U u) (b : Rel N V v) :
    Rel N (jm U V) (Ops.mul op u v) := by
  intro n hn
  refine ⟨conv_ok n (fun j hj=>(a j (hj.trans hn)).1) (fun j hj=>(b j (hj.trans hn)).1),?_⟩
  change encloses _ (convolution u.2 v.1 n+convolution u.1 v.2 n)
  simp only [convolution,←Finset.sum_add_distrib]
  exact sums_ok _ fun k hk => boxAdd_sound
    (boxMul_sound (a k (by omega)).2 (b (n-k) (by omega)).1)
    (boxMul_sound (a k (by omega)).1 (b (n-k) (by omega)).2)

theorem dirRhs_sound {p : Parameters} (hp : Valid p) {X W : Fin 4→Series} {B D : Series}
    {x w : Fin 4→Sequence} {r b : Sequence} (n : ℕ)
    (hx : ∀ i k, k≤n → encloses (X i k) (x i k)) (hw : ∀ i k, k≤n → encloses (W i k) (w i k))
    (hb : ∀ k≤n, encloses (B k) (b k))
    (hd : ∀ k≤n, encloses (D k) (burnDirection leftParam r (w 1) b k)) (i : Fin 4) :
    encloses (dirRhs p X W B D n i) (tangentSeries x w r b n i) := by
  let vSq : JetBox := (fun k=>if k=0 then boxMul p.vol p.vol else point 0,fun _=>point 0)
  have qv : Rel n vSq (Ops.const op ((zndVolume 0)^2)) := by
    intro k _
    constructor
    · change encloses (if k=0 then _ else _) (if k=0 then _ else _)
      split
      · simpa [pow_two] using boxMul_sound hp.vol hp.vol
      · exact_mod_cast point_ok 0
    · change encloses (point 0) (if k=0 then 0 else 0)
      simp only [ite_self]
      exact_mod_cast point_ok 0
  have xx i : Rel n (X i,W i) (x i,w i) := fun k hk=>⟨hx i k hk,hw i k hk⟩
  have bb : Rel n (B,D) (b,burnDirection leftParam r (w 1) b) := fun k hk=>⟨hb k hk,hd k hk⟩
  have four : encloses (point 4) 4 := by exact_mod_cast point_ok 4
  have twenty : encloses (point 20) 20 := by exact_mod_cast point_ok 20
  have two : encloses (point 2) 2 := by exact_mod_cast point_ok 2
  have half : encloses (point (1/2)) (1/2) := by simpa using point_ok (1/2)
  have sq := rel_mul (xx 0) (xx 0)
  have v2 := rel_add (rel_add sq (rel_scale (boxMul_sound two hp.vol) (xx 0))) qv
  have qz := rel_scale hp.heat (rel_add (xx 2) (xx 3))
  have en := rel_add (rel_sub (rel_sub (rel_scale hp.eg (xx 0)) (xx 1)) qz) (rel_scale half sq)
  have dz := rel_scale twenty (rel_mul v2 (xx 3))
  fin_cases i
  · exact ((rel_sub (rel_sub (rel_scale hp.a00 (xx 0)) (rel_scale four (xx 1))) (rel_scale twenty sq)) n le_rfl).2
  · exact ((rel_add (rel_sub (rel_scale hp.a10 (xx 0)) (rel_scale (boxMul_sound twenty hp.vol) (rel_add (xx 1) qz)))
      (rel_scale twenty (rel_mul (xx 0) en))) n le_rfl).2
  · exact (dz n le_rfl).2
  · exact ((rel_sub (rel_scale hp.rate (rel_mul bb (xx 2))) dz) n le_rfl).2

#print axioms dirRhs_sound
end HopfSpec.Round2hTaylor

