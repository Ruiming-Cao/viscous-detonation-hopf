import Round2hDualCheck
import Round2hTaylorPassage

noncomputable section
open Set
namespace HopfSpec.Round2hTaylor

/-- A rectangular enclosure of the physical state and the four variation columns. -/
def jetBox (a : Box) (d : Fin 4 → Box) (y : MovingField.Variations) : Prop :=
  y.1∈boxSet a ∧ ∀ j, y.2 j∈boxSet (d j)

/-- Each scalar component may use its own point in Taylor's remainder.
    All component intervals refer to the same physical curve. -/
theorem dual_endpoint {p : Parameters} (hp : Valid p)
    {a b : Table} {ad bd : Fin 4 → Table} {o : Box} {od : Fin 4 → Box}
    {h : ℚ} (hh : 0<(h:ℝ)) {m k n : ℕ}
    (ca : dualCheck p a ad h m k n=true) (cb : dualCheck p b bd h m k (n+1)=true)
    (ec : endCheck a b o n=true) (ed : ∀ j, endCheck (ad j) (bd j) (od j) n=true)
    {y : ℝ → MovingField.Variations}
    (ode : ∀ t∈Icc 0 (h:ℝ), HasDerivWithinAt y (MovingField.variationalField (y t)) (Icc 0 (h:ℝ)) t)
    (dom : ∀ t∈Icc 0 (h:ℝ), CoarseEuler.admissible (y t).1)
    (ini : jetBox (inlet a) (fun j => inlet (ad j)) (y 0))
    (tube : ∀ t∈Ioo 0 (h:ℝ), jetBox (inlet b) (fun j => inlet (bd j)) (y t)) :
    jetBox o od (y h) := by
  have vol := fun t ht => (dom t ht).1
  have hot := fun t ht => (dom t ht).2
  have sm := MovingField.variational_solution_smooth hh ode hot
  have low := dualCheck_sound hp ca hh (left_mem_Icc.mpr hh.le) ini.1 ini.2 ode vol hot
  have high t (ht : t∈Ioo 0 (h:ℝ)) :=
    dualCheck_sound hp cb hh (Ioo_subset_Icc_self ht) (tube t ht).1 (tube t ht).2
      ode vol hot (n+1) le_rfl
  constructor
  · exact sharp_endpoint hh (contDiffOn_pi.mp sm.fst) (fun l hl => (low l hl).1.x)
      (fun t ht => (high t ht).1.x) ec
  · intro j
    exact sharp_endpoint hh (contDiffOn_pi.mp (contDiffOn_pi.mp sm.snd j))
      (fun l hl => ((low l hl).2 j).x) (fun t ht => ((high t ht).2 j).x) (ed j)

#print axioms dual_endpoint
end HopfSpec.Round2hTaylor
