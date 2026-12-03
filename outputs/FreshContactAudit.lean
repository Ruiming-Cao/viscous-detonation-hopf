import HopfSpec.Checks
import HopfSpec.SectionArchive

noncomputable section
open Filter
open scoped Topology
namespace HopfSpec.FreshContact

def state (v z : ℝ) : State := ![v, 0, freshEnergy*v, z]

def direction (a b : ℝ) : State := ![a, 0, freshEnergy*a, b]

/-- All states on this plane have the same pressure and vanishing velocity. -/
theorem contact_flux {v : ℝ} (hv : 0 < v) (z : ℝ) :
    advective (state v z) - state v z = advective fresh - fresh - direction (v-1) (z-1) := by
  funext i
  fin_cases i <;> simp [advective,pressure,fresh,internal,state,direction] <;> ring_nf
  field_simp [hv.ne']

/-- The physical flux in the co-moving frame has speed -1 along every
linear combination of the gas-contact and species directions. -/
theorem fresh_directional_derivative (a b : ℝ) :
    HasDerivAt (fun t : ℝ =>
      advective (state (1+t*a) (1+t*b)) - state (1+t*a) (1+t*b))
      (-direction a b) 0 := by
  have pos : ∀ᶠ t : ℝ in nhds 0, 0 < 1+t*a :=
    (show ContinuousAt (fun t : ℝ => 1+t*a) 0 by fun_prop).eventually
      (lt_mem_nhds (show (0:ℝ) < 1+0*a by simp))
  have eqn : (fun t : ℝ => advective (state (1+t*a) (1+t*b)) - state (1+t*a) (1+t*b))
      =ᶠ[nhds 0] (fun t : ℝ => (advective fresh-fresh)-t • direction a b) := by
    filter_upwards [pos] with t ht
    rw [contact_flux ht]
    congr 1
    funext i
    fin_cases i <;> simp [direction]
    ring
  have diff := (hasDerivAt_id (0:ℝ)).smul_const (direction a b)
  exact (by simpa using diff.const_sub (advective fresh-fresh) :
    HasDerivAt (fun t : ℝ => (advective fresh-fresh)-t • direction a b) (-direction a b) 0).congr_of_eventuallyEq eqn

theorem direction_injective : Function.Injective (fun p : ℝ × ℝ => direction p.1 p.2) := by
  intro p q h
  exact Prod.ext (congrFun h 0) (congrFun h 3)

#print axioms contact_flux
#print axioms fresh_directional_derivative
#print axioms direction_injective
end HopfSpec.FreshContact
