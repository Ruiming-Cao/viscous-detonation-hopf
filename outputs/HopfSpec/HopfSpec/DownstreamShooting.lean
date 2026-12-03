import HopfSpec.ColdSlice
import HopfSpec.ReducedSection
import HopfSpec.PhaseCrossing

noncomputable section
open Set Metric
namespace HopfSpec

/-- Time increases in the physical direction. The cold section is at time zero.
A backward continuation and its marker bracket are explicit inputs. -/
structure ColdPhaseArc (σ : ℝ) (c : CutoffPoint) where
  orbit : ℝ → ProfilePoint
  lo : ℝ
  hi : ℝ
  ordered : lo ≤ hi
  before : hi ≤ -1
  anchor : orbit 0=coldSlice σ c
  sol : solvesOn (fun _ => profileField leftParam) orbit (lo-180) 0
  tube : ∀ t ∈ Icc lo hi, phaseBox (orbit t)
  bracket : orbit lo 0 ≤ marker ∧ marker ≤ orbit hi 0

theorem downstream_phase_unique {σ c} (A : ColdPhaseArc σ c) :
    ∃! s : ℝ, s ∈ Icc A.lo A.hi ∧ A.orbit s 0=marker := by
  have sub : Icc A.lo A.hi ⊆ Icc (A.lo-180) 0 := fun t ht =>
    ⟨by linarith only [ht.1],by linarith only [ht.2,A.before]⟩
  have ode : solvesOn (fun _ => profileField leftParam) A.orbit A.lo A.hi :=
    fun t ht => (A.sol t (sub ht)).mono sub
  have cont : ContinuousOn (fun t => A.orbit t 0) (Icc A.lo A.hi) :=
    fun t ht => (hasDerivWithinAt_pi.mp (ode t ht) 0).continuousWithinAt
  obtain ⟨s,hs,hit⟩ := intermediate_value_Icc A.ordered cont A.bracket
  have inc : StrictMonoOn (fun t => A.orbit t 0) (Icc A.lo A.hi) := by
    intro x hx y hy lt
    have m := (marker_secant (a := leftParam) ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
      ode A.tube hx hy lt.le).1
    change A.orbit x 0 < A.orbit y 0
    linarith
  exact ⟨s,⟨hs,hit⟩,fun t h => inc.injOn h.1 hs (h.2.trans hit.symm)⟩

def downstreamPhase {σ c} (A : ColdPhaseArc σ c) : ℝ :=
  Classical.choose (downstream_phase_unique A).exists

theorem downstream_phase_spec {σ c} (A : ColdPhaseArc σ c) :
    downstreamPhase A ∈ Icc A.lo A.hi ∧ A.orbit (downstreamPhase A) 0=marker :=
  Classical.choose_spec (downstream_phase_unique A).exists

/-- Use the clock of block_matching_iff, whose marker is at 184. -/
def phaseOrbit {σ c} (A : ColdPhaseArc σ c) (t : ℝ) : ProfilePoint :=
  A.orbit (t+(downstreamPhase A-184))

theorem phase_orbit_solves {σ c} (A : ColdPhaseArc σ c) :
    solvesOn (fun _ => profileField leftParam) (phaseOrbit A) 4 185 ∧
    phaseOrbit A 184 0=marker ∧ phaseOrbit A 4=A.orbit (downstreamPhase A-180) ∧
    phaseOrbit A 185=A.orbit (downstreamPhase A+1) := by
  obtain ⟨hs,hit⟩ := downstream_phase_spec A
  have maps : MapsTo (fun t : ℝ => t+(downstreamPhase A-184)) (Icc 4 185) (Icc (A.lo-180) 0) :=
    by
      intro t ht
      change A.lo-180 ≤ t+(downstreamPhase A-184) ∧ t+(downstreamPhase A-184) ≤ 0
      exact ⟨by linarith only [ht.1,hs.1],by linarith only [ht.2,hs.2,A.before]⟩
  refine ⟨?_,?_,?_,?_⟩
  · intro t ht
    have d := (A.sol _ (maps ht)).scomp t ((hasDerivAt_id t).add_const (downstreamPhase A-184)).hasDerivWithinAt maps
    simpa only [Function.comp_def,id_eq,one_smul,phaseOrbit] using d
  · simpa only [phaseOrbit,show 184+(downstreamPhase A-184)=downstreamPhase A by ring] using hit
  · exact congrArg A.orbit (by ring)
  · exact congrArg A.orbit (by ring)

/-- The sum of the species coordinate and flux is constant on a cold interval,
including intervals traced backward from an anchor. -/
theorem cold_interval_balance {a l r : ℝ} {w : ℝ → ProfilePoint}
    (sol : solvesOn (fun _ => profileField a) w l r) (cold : ∀ t ∈ Icc l r, w t 1 ≤ ignitionTemp)
    {s t : ℝ} (hs : s ∈ Icc l r) (ht : t ∈ Icc l r) : w t 2+w t 3=w s 2+w s 3 := by
  let Z x := w x 2+w x 3
  have hd (x) (hx : x ∈ Icc l r) : HasDerivWithinAt Z 0 (Icc l r) x := by
    have d := hasDerivWithinAt_pi.mp (sol x hx)
    convert (d 2).add (d 3) using 1
    have hi : internal (liftProfilePoint (w x))=w x 1 := by simp [internal,liftProfilePoint]
    have hz : consumption a (liftProfilePoint (w x))=0 := by
      simp [consumption,hi,ignition,if_neg (not_lt.mpr (cold x hx))]
    change 0=(w x 0)^2*w x 3/diffusivity +
      (consumption a (liftProfilePoint (w x))-(w x 0)^2*w x 3/diffusivity)
    rw [hz]
    ring
  have bound := (convex_Icc l r).norm_image_sub_le_of_norm_hasDerivWithin_le hd
    (C := (0:ℝ)) (by simp) hs ht
  exact sub_eq_zero.mp (norm_le_zero_iff.mp (by simpa using bound))

theorem phase_orbit_cold_plane {σ c} (A : ColdPhaseArc σ c)
    (hc : ∀ t ∈ Icc (downstreamPhase A+1) 0, A.orbit t 1 ≤ ignitionTemp) :
    phaseOrbit A 185 2+phaseOrbit A 185 3=1 := by
  have hs := (downstream_phase_spec A).1
  have e : downstreamPhase A+1 ≤ 0 := by linarith only [hs.2,A.before]
  have sub : Icc (downstreamPhase A+1) 0 ⊆ Icc (A.lo-180) 0 :=
    fun t ht => ⟨by linarith only [ht.1,hs.1],ht.2⟩
  have bal := cold_interval_balance (fun t ht => (A.sol t (sub ht)).mono sub) hc
    (right_mem_Icc.mpr e) (left_mem_Icc.mpr e)
  rw [(phase_orbit_solves A).2.2.2,bal,A.anchor]
  exact ((cold_slice_eq_iff σ c _).1 rfl).2.2.1

/-- Within the bracket, a scalar marker error controls the phase error. -/
theorem downstream_phase_error {σ c} (A : ColdPhaseArc σ c) {t : ℝ} (ht : t ∈ Icc A.lo A.hi) :
    3*|t-downstreamPhase A| ≤ |A.orbit t 0-marker| := by
  have sub : Icc A.lo A.hi ⊆ Icc (A.lo-180) 0 := fun x hx =>
    ⟨by linarith only [hx.1],by linarith only [hx.2,A.before]⟩
  have ode : solvesOn (fun _ => profileField leftParam) A.orbit A.lo A.hi :=
    fun x hx => (A.sol x (sub hx)).mono sub
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  obtain ⟨hs,eqn⟩ := downstream_phase_spec A
  rcases le_total (downstreamPhase A) t with h | h
  · have m := (marker_secant ha ode A.tube hs ht h).1
    rw [eqn] at m
    rw [abs_of_nonneg (sub_nonneg.mpr h)]
    exact m.trans (le_abs_self _)
  · have m := (marker_secant ha ode A.tube ht hs h).1
    rw [eqn] at m
    rw [abs_of_nonpos (sub_nonpos.mpr h)]
    linarith only [m,neg_le_abs (A.orbit t 0-marker)]

/-- With a common Lipschitz tube and bracket, the trace is independent of which
backward ODE certificate represents the anchored orbit. -/
theorem downstream_arc_unique {σ c} (A B : ColdPhaseArc σ c)
    (lo : A.lo=B.lo) (hi : A.hi=B.hi) {D : Set ProfilePoint} {K : NNReal}
    (lip : LipschitzOnWith K (profileField leftParam) D)
    (memA : ∀ t ∈ Ioc (A.lo-180) 0, A.orbit t ∈ D)
    (memB : ∀ t ∈ Ioc (B.lo-180) 0, B.orbit t ∈ D) :
    EqOn A.orbit B.orbit (Icc (A.lo-180) 0) ∧ downstreamPhase A=downstreamPhase B ∧
      EqOn (phaseOrbit A) (phaseOrbit B) (Icc 4 185) := by
  have solB : solvesOn (fun _ => profileField leftParam) B.orbit (A.lo-180) 0 := lo ▸ B.sol
  have same := ODE_solution_unique_of_mem_Icc_left (v := fun _ => profileField leftParam) (s := fun _ => D)
    (fun _ _ => lip) (fun t ht => (A.sol t ht).continuousWithinAt)
    (fun t ht => (A.sol t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    memA (fun t ht => (solB t ht).continuousWithinAt)
    (fun t ht => (solB t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun t ht => memB t (lo ▸ ht)) (A.anchor.trans B.anchor.symm)
  have hs := (downstream_phase_spec A).1
  have atPhase := same (show downstreamPhase A ∈ Icc (A.lo-180) 0 from
    ⟨by linarith only [hs.1],by linarith only [hs.2,A.before]⟩)
  have mark : B.orbit (downstreamPhase A) 0=marker := atPhase ▸ (downstream_phase_spec A).2
  have phase := (downstream_phase_unique B).unique
    (show downstreamPhase A ∈ Icc B.lo B.hi ∧ B.orbit (downstreamPhase A) 0=marker from
      ⟨by simpa only [← lo,← hi] using hs,mark⟩) (downstream_phase_spec B)
  refine ⟨same,phase,?_⟩
  intro t ht
  unfold phaseOrbit
  rw [← phase]
  exact same (show t+(downstreamPhase A-184) ∈ Icc (A.lo-180) 0 from
    ⟨by linarith only [ht.1,hs.1],by linarith only [ht.2,hs.2,A.before]⟩)

end HopfSpec
