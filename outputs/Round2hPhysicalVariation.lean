import Round2hFlowPhysical
import Round2hMatching
import Round2hDualCheck

noncomputable section
open Set
open scoped Topology
namespace HopfSpec.PhysicalFlow

/-- Coordinates of the actual state and of the four columns of its ambient derivative. -/
def jetCurve (x : ProfilePoint) (t : ℝ) : MovingField.Variations :=
  (trajectory t x, fun j=>fderiv ℝ (trajectory t) x (PhysicalMatching.axis j))

abbrev Entrance (i : Fin 672) (x : ProfilePoint) :=
  ‖x-TransitionMatching.archivedCenters (CoarseEuler.entrance672 i)‖≤
    (FrozenMatching.nodeWeight (CoarseEuler.entrance672 i):ℝ)

theorem physical_jet (i : Fin 672) {x : ProfilePoint} (hx : Entrance i x) :
    jetCurve x 0=(x,PhysicalMatching.axis) ∧
    (∀ s∈Icc 0 (1/4), CoarseEuler.admissible (jetCurve x s).1) ∧
    (∀ s∈Icc 0 (1/4), HasDerivWithinAt (jetCurve x)
      (MovingField.variationalField (jetCurve x s)) (Icc 0 (1/4)) s) ∧
    ∀ j, (jetCurve x (1/4)).2 j=fderiv ℝ (trajectory (1/4)) x (PhysicalMatching.axis j) := by
  obtain ⟨near,J,j0,dj,vj⟩ := all_quarters_derivative i hx
  have valid := near.self_of_nhds
  have je t (ht : t∈Icc 0 (1/4:ℝ)) : fderiv ℝ (trajectory t) x=J t := (dj t ht).fderiv
  refine ⟨?_,valid.2.2,?_,fun _=>rfl⟩
  · simp [jetCurve,valid.1,je 0 (by constructor <;> norm_num),j0]
  · intro s hs
    have ad := valid.2.2 s hs
    have ds : HasDerivWithinAt (fun t=>trajectory t x) (MovingField.rhs (trajectory s x)) (Icc 0 (1/4)) s := by
      rw [MovingField.rhs_physical ad.1 ad.2]
      exact valid.2.1 s hs
    have dd j : HasDerivWithinAt (fun t=>(jetCurve x t).2 j)
        (MovingField.tangent (trajectory s x) ((jetCurve x s).2 j)) (Icc 0 (1/4)) s := by
      rw [MovingField.tangent_physical ad.1 ad.2]
      change HasDerivWithinAt _ (fderiv ℝ baseField _ (fderiv ℝ (trajectory s) x _)) _ _
      rw [je s hs]
      exact (vj (PhysicalMatching.axis j) s hs).congr_of_mem
        (fun t ht=>congrArg (fun a : StateOperator => a (PhysicalMatching.axis j)) (je t ht)) hs
    exact ds.prodMk (hasDerivWithinAt_pi.mpr dd)

private theorem substepTime {a h s : ℝ} (ha : 0≤a) (hend : a+h≤1/4) (hs : s∈Icc 0 h) :
    s+a∈Icc 0 (1/4:ℝ) :=
  ⟨add_nonneg hs.1 ha,by linarith only [hend,hs.2]⟩

theorem physical_jet_substep (i : Fin 672) {x : ProfilePoint} (hx : Entrance i x)
    {a h : ℝ} (ha : 0≤a) (hend : a+h≤1/4) :
    (∀ s∈Icc 0 h, CoarseEuler.admissible (jetCurve x (s+a)).1) ∧
    ∀ s∈Icc 0 h, HasDerivWithinAt (fun z=>jetCurve x (z+a))
      (MovingField.variationalField (jetCurve x (s+a))) (Icc 0 h) s := by
  obtain ⟨_,ad,ode,_⟩ := physical_jet i hx
  refine ⟨fun _ hs=>ad _ (substepTime ha hend hs),?_⟩
  intro s hs
  simpa only [Function.comp_def,id_eq,one_smul] using (ode _ (substepTime ha hend hs)).scomp s
    (((hasDerivAt_id s).add_const a).hasDerivWithinAt (s:=Icc 0 h)) (fun _ ht=>substepTime ha hend ht)

/-- Consume a concrete 20D Taylor check on any translated quarter substep,
with only zeroth-order inclusions at the chosen sampling time left to certify. -/
theorem physical_dualCheck (i : Fin 672) {x : ProfilePoint} (hx : Entrance i x)
    {p u v h m k N} (hp : Round2hTaylor.Valid p) (hc : Round2hTaylor.dualCheck p u v h m k N=true)
    (hh : 0<(h:ℝ)) {a t : ℝ} (ha : 0≤a) (hend : a+h≤1/4) (ht : t∈Icc 0 (h:ℝ))
    (xy : ∀ k, encloses (u.x k 0) (trajectory (t+a) x k))
    (dy : ∀ j k, encloses ((v j).x k 0) (fderiv ℝ (trajectory (t+a)) x (PhysicalMatching.axis j) k))
    (n : ℕ) (hn : n≤N) :
    Round2hTaylor.Holds u h t (fun s=>trajectory (s+a) x) n ∧
    ∀ j, Round2hTaylor.DirHolds (v j) h t (fun s=>jetCurve x (s+a)) j n := by
  obtain ⟨ad,ode⟩ := physical_jet_substep i hx ha hend
  exact Round2hTaylor.dualCheck_sound hp hc hh ht xy dy ode (fun s hs=>(ad s hs).1)
    (fun s hs=>(ad s hs).2) n hn

#print axioms physical_jet
#print axioms physical_dualCheck
end HopfSpec.PhysicalFlow

