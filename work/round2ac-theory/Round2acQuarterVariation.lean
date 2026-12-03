import Round2acPhysicalJet
import Round2acStrictProxy
import Round2acTube

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec.ParamQuarter

/-- The derivative of the physical solution at any closed-quarter time, with respect to
both parameter and inlet. Its time evolution is the inhomogeneous physical variational
equation, and its initial value is projection to the inlet component. -/
theorem quarter_variation {a : ℝ} {x : ProfilePoint} (ha : 0<a) (existsPath : ∃ u, Valid a x u) :
    ∃ J : ℝ → Aug →L[ℝ] ProfilePoint, J 0=ContinuousLinearMap.snd ℝ ℝ ProfilePoint ∧
      (∀ t∈ParamFlow.Quarter, HasStrictFDerivAt (fun q : Aug => trajectory q.1 t q.2)
        (J t) (a,x)) ∧
      ∀ h t, t∈ParamFlow.Quarter → HasDerivWithinAt (fun s => J s h)
        (fderiv ℝ (fun q : Aug => field q.1 q.2) (a,trajectory a t x) (h.1,J t h))
        ParamFlow.Quarter t := by
  have hu := trajectory_valid ha existsPath
  obtain ⟨G,K,U,S,r,sm,supp,_,op,sub,eqS,hr,init,sol,pair,base,localU⟩ :=
    ParamTube.local_flow domain_open augmented_smooth (by norm_num : 0≤(1/4:ℝ)) (augmented_path hu)
      (fun t ht => (show (a,trajectory a t x) ∈ domain from ⟨ha,hu.2.2 t ht⟩))
  have center (t) (ht : t∈ParamFlow.Quarter) : U t (a,x)=(a,trajectory a t x) := by
    simpa only [hu.1] using base t ht
  have near : ∀ᶠ q : Aug in 𝓝 (a,x), q ∈ ball (a,trajectory a 0 x) r := by
    rw [show trajectory a 0 x=x from hu.1]; exact ball_mem_nhds _ hr
  have paths : ∀ᶠ q : Aug in 𝓝 (a,x), 0<q.1 ∧ Valid q.1 q.2 (fun t => (U t q).2) := by
    filter_upwards [near,(continuous_fst.tendsto (a,x)) (Ioi_mem_nhds ha)] with q hq pos
    obtain ⟨inS,ode⟩ := localU q hq
    exact ⟨pos,project_path (init q) ode (fun t ht => sub (inS t ht))⟩
  have inS := (localU (a,x) (mem_of_mem_nhds near)).1
  have agree (t) (ht : t∈ParamFlow.Quarter) : G =ᶠ[𝓝 (U t (a,x))] augmented :=
    Filter.mem_of_superset (op.mem_nhds (inS t ht)) (fun _ hz => eqS hz)
  obtain ⟨H,jac⟩ := compact_derivative_lipschitz sm supp
  obtain ⟨W,v0,der,jet⟩ := ParamFlow.proxy_time_strict sm jac init sol pair (a,x)
  let P := ContinuousLinearMap.snd ℝ ℝ ProfilePoint
  refine ⟨fun t => P.comp (W t),by simp [P,v0],?_,?_⟩
  · intro t ht
    have d := P.hasStrictFDerivAt.comp (a,x) (der t ht)
    exact d.congr_of_eventuallyEq (paths.mono fun q h => (trajectory_of_solution h.1 h.2 ht).symm)
  · intro h t ht
    have d := (true_variation v0 jet agree (fun s hs => sub (inS s hs)) h).2 t ht
    rw [center t ht] at d
    exact d

#print axioms quarter_variation
end HopfSpec.ParamQuarter
