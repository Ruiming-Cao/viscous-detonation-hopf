import Round2acAugment
import Round2acTube
import Round2acStrictProxy

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec.ParamQuarter

/-- A positive quarter orbit has a common neighborhood of true trajectories.
Every time slice of this same family has a joint strict derivative in parameter and inlet. -/
theorem quarter_strict {a : ℝ} {x : ProfilePoint} (ha : 0<a)
    (existsPath : ∃ u, Valid a x u) :
    (∀ᶠ q : Aug in 𝓝 (a,x), Valid q.1 q.2 (fun t => trajectory q.1 t q.2)) ∧
    ∀ t∈Icc 0 (1/4:ℝ), ∃ D : Aug →L[ℝ] ProfilePoint,
      HasStrictFDerivAt (fun q : Aug => trajectory q.1 t q.2) D (a,x) := by
  obtain ⟨u,hu⟩ := existsPath
  obtain ⟨G,K,U,V,r,sm,supp,_,_,sub,_,hr,init,sol,pair,_,localU⟩ :=
    ParamTube.local_flow domain_open augmented_smooth (by norm_num : 0≤(1/4:ℝ)) (augmented_path hu)
      (fun t ht => (show (a,u t) ∈ domain from ⟨ha,hu.2.2 t ht⟩))
  have near : ∀ᶠ q : Aug in 𝓝 (a,x), q ∈ ball (a,u 0) r := by
    rw [hu.1]
    exact ball_mem_nhds _ hr
  have paths : ∀ᶠ q : Aug in 𝓝 (a,x), 0<q.1 ∧ Valid q.1 q.2 (fun t => (U t q).2) := by
    filter_upwards [near,(continuous_fst.tendsto (a,x)) (Ioi_mem_nhds ha)] with q hq pos
    obtain ⟨inV,ode⟩ := localU q hq
    exact ⟨pos,project_path (init q) ode (fun t ht => sub (inV t ht))⟩
  obtain ⟨H,jac⟩ := compact_derivative_lipschitz sm supp
  obtain ⟨W,_,der,_⟩ := ParamFlow.proxy_time_strict sm jac init sol pair (a,x)
  refine ⟨paths.mono (fun q h => trajectory_valid h.1 ⟨_,h.2⟩),?_⟩
  intro t ht
  have d := (ContinuousLinearMap.snd ℝ ℝ ProfilePoint).hasStrictFDerivAt.comp (a,x) (der t ht)
  refine ⟨_,d.congr_of_eventuallyEq ?_⟩
  exact paths.mono fun q h => (trajectory_of_solution h.1 h.2 ht).symm

end HopfSpec.ParamQuarter
