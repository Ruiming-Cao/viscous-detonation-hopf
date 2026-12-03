import Round2yConnector
import Round2xPhysical
import TailToZero

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch

theorem base_profile_of_rows
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ W : ℝ → ProfilePoint, isProfile leftParam (fun t => liftProfilePoint (W t)) ∧
      (∀ t, 0<W t 0 ∧ 1/20≤W t 1 ∧ 0≤W t 2 ∧ 0≤W t 3 ∧ W t 2+W t 3≤1) ∧
      Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2+W t 3) ∧
      W 0 0=marker ∧ deriv (fun x => W x 0) 0∈Icc (3:ℝ) 4 ∧ (∀ x>0, marker<W x 0) ∧
      isFront (fun _ x => liftProfilePoint (W x)) id ∧
      ∀ t, frontSpeed (fun _ x => liftProfilePoint (W x)) id t=1 :=
  ProfilePhysical.matched_profile (orbit_after_677 VerifiedTail.next164 rows)

#print axioms base_profile_of_rows
end HopfSpec.MixedReport.FrozenRows
