import Round2hStrictTube
import Round2hDualEndpoint
import Round2hPhysicalVariation

noncomputable section
open Set
namespace HopfSpec.Round2hTaylor
open MovingTaylor StrictTube

def jetCell (a : Table) (d : Fin 4→Table) (n : ℕ) : Index → QInterval
  | .inl k => a.x k n
  | .inr (k,j) => (d j).x k n

private theorem jet_zero {a d y} : jetBox (inlet a) (fun j=>inlet (d j)) y ↔
    ∀ i, encloses (jetCell a d 0 i) (coordinate y i) := by
  constructor
  · intro h i
    cases i with
    | inl k => exact h.1 k
    | inr p => exact h.2 p.2 p.1
  · intro h
    exact ⟨fun k=>h (.inl k),fun j k=>h (.inr (k,j))⟩

/-- The first coefficient already includes the substep width. Each scalar test
    is the exact strict inclusion for X+[0,1] times this coefficient. -/
def strictJetCheck (a b : Table) (ad bd : Fin 4 → Table) : Bool :=
  decide (∀ i : Index, (jetCell b bd 0 i).fst <
      (jetCell a ad 0 i).fst+min 0 (jetCell b bd 1 i).fst ∧
    (jetCell a ad 0 i).snd+max 0 (jetCell b bd 1 i).snd < (jetCell b bd 0 i).snd)

private theorem coord_deriv {h : ℝ} {y : ℝ→MovingField.Variations}
    (ode : ∀ t∈Icc 0 h, HasDerivWithinAt y (MovingField.variationalField (y t)) (Icc 0 h) t)
    (i : Index) (t : ℝ) (ht : t∈Icc 0 h) :
    HasDerivWithinAt (fun s=>coordinate (y s) i) (coordinate (MovingField.variationalField (y t)) i)
      (Icc 0 h) t := by
  cases i with
  | inl k => exact hasDerivWithinAt_pi.mp (ode t ht).fst k
  | inr p => exact hasDerivWithinAt_pi.mp (hasDerivWithinAt_pi.mp (ode t ht).snd p.2) p.1

/-- Establish the whole rectangular tube directly on a given physical jet.
    Its derivative bound is read from the checked first Taylor coefficient at
    every earlier in-tube point of the same curve. -/
theorem tube_of_first_coefficient {p : Parameters} (hp : Valid p)
    {a b : Table} {ad bd : Fin 4→Table} {h : ℚ} (hh : 0<(h:ℝ)) {m k n : ℕ}
    (cb : dualCheck p b bd h m k (n+1)=true) (ct : strictJetCheck a b ad bd=true)
    {y : ℝ→MovingField.Variations}
    (ode : ∀ t∈Icc 0 (h:ℝ), HasDerivWithinAt y (MovingField.variationalField (y t)) (Icc 0 (h:ℝ)) t)
    (dom : ∀ t∈Icc 0 (h:ℝ), CoarseEuler.admissible (y t).1)
    (ini : jetBox (inlet a) (fun j=>inlet (ad j)) (y 0)) :
    ∀ t∈Icc 0 (h:ℝ), jetBox (inlet b) (fun j=>inlet (bd j)) (y t) := by
  let L (i : Index) : ℝ := (jetCell b bd 0 i).fst
  let R (i : Index) : ℝ := (jetCell b bd 0 i).snd
  let A (i : Index) : ℝ := (jetCell b bd 1 i).fst
  let B (i : Index) : ℝ := (jetCell b bd 1 i).snd
  have all := StrictTube.stay hh.le (fun i t=>coordinate (y t) i)
    (fun i t=>coordinate (MovingField.variationalField (y t)) i) L R
    (fun i=>A i/h) (fun i=>B i/h) (coord_deriv ode)
  have slopes t (ht : t∈Icc 0 (h:ℝ)) (mem : ∀ i,L i≤coordinate (y t) i ∧ coordinate (y t) i≤R i) (i : Index) :
      A i/h ≤ coordinate (MovingField.variationalField (y t)) i ∧
      coordinate (MovingField.variationalField (y t)) i ≤ B i/h := by
    have jb := jet_zero.mpr mem
    have bounds := dualCheck_sound hp cb hh ht jb.1 jb.2 ode (fun z hz=>(dom z hz).1)
      (fun z hz=>(dom z hz).2) 1 (by omega)
    have co : encloses (jetCell b bd 1 i) (coefficient (fun z=>coordinate (y z) i) h 1 t) := by
      cases i with
      | inl k => exact bounds.1.x k
      | inr q => exact (bounds.2 q.2).x q.1
    have eqn := coefficient_of_ode hh (coord_deriv ode i) 0 ht
    simp [coefficient] at eqn
    rw [show coefficient (fun z=>coordinate (y z) i) h 1 t =
        h*coordinate (MovingField.variationalField (y t)) i by simpa [coefficient] using eqn] at co
    exact ⟨(div_le_iff₀ hh).mpr (by simpa [mul_comm] using co.1),
      (le_div_iff₀ hh).mpr (by simpa [mul_comm] using co.2)⟩
  have margins t (ht : t∈Icc 0 (h:ℝ)) (i : Index) :
      L i<coordinate (y 0) i+t*(A i/h) ∧ coordinate (y 0) i+t*(B i/h)<R i := by
    have q := (of_decide_eq_true ct) i
    have qa := (Rat.cast_lt (K:=ℝ)).mpr q.1
    have qb := (Rat.cast_lt (K:=ℝ)).mpr q.2
    push_cast at qa qb
    have f0 : 0≤t/h := div_nonneg ht.1 hh.le
    have f1 : t/h≤1 := (div_le_one hh).mpr ht.2
    have lo : min 0 (A i)≤t/h*A i := by
      rcases le_total 0 (A i) with p|p
      · exact (min_le_left ..).trans (mul_nonneg f0 p)
      · exact (min_le_right ..).trans (by simpa using mul_le_mul_of_nonpos_right f1 p)
    have hi : t/h*B i≤max 0 (B i) := by
      rcases le_total 0 (B i) with p|p
      · exact (by simpa using mul_le_mul_of_nonneg_right f1 p : t/h*B i≤B i).trans (le_max_right ..)
      · exact (mul_nonpos_of_nonneg_of_nonpos f0 p).trans (le_max_left ..)
    have initial := jet_zero.mp ini i
    rw [show t*(A i/h)=t/h*A i by ring,show t*(B i/h)=t/h*B i by ring]
    exact ⟨qa.trans_le (add_le_add initial.1 lo),(add_le_add initial.2 hi).trans_lt qb⟩
  exact fun t ht=>jet_zero.mpr fun i=>⟨((all slopes margins t ht) i).1.le,((all slopes margins t ht) i).2.le⟩

/-- One certified translated step of the fixed physical trajectory and its ambient derivative. -/
theorem actual_jet_endpoint (i : Fin 672) {x : ProfilePoint} (hx : PhysicalFlow.Entrance i x)
    {p : Parameters} (hp : Valid p) {a b : Table} {ad bd : Fin 4→Table} {o : Box} {od : Fin 4→Box}
    {h : ℚ} (hh : 0<(h:ℝ)) {t₀ : ℝ} (start : 0≤t₀) (stop : t₀+h≤1/4) {m k n : ℕ}
    (ca : dualCheck p a ad h m k n=true) (cb : dualCheck p b bd h m k (n+1)=true)
    (ct : strictJetCheck a b ad bd=true)
    (ec : endCheck a b o n=true) (ed : ∀ j,endCheck (ad j) (bd j) (od j) n=true)
    (ini : jetBox (inlet a) (fun j=>inlet (ad j)) (PhysicalFlow.jetCurve x t₀)) :
    jetBox o od (PhysicalFlow.jetCurve x (t₀+h)) := by
  obtain ⟨dom,ode⟩ := PhysicalFlow.physical_jet_substep i hx start stop
  have hi : jetBox (inlet a) (fun j=>inlet (ad j)) (PhysicalFlow.jetCurve x (0+t₀)) := by simpa using ini
  have stay := tube_of_first_coefficient hp hh cb ct ode dom hi
  simpa only [add_comm (h:ℝ) t₀] using dual_endpoint hp hh ca cb ec ed ode dom hi
    (fun t ht=>stay t (Ioo_subset_Icc_self ht))
#print axioms tube_of_first_coefficient
#print axioms actual_jet_endpoint
end HopfSpec.Round2hTaylor
