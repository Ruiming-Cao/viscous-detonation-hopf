import Round2adPhysical

noncomputable section
open Filter Topology
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes

private theorem eval_free {a : ℝ} (ha : 0<a) (x : ProfilePoint) :
    ContinuousAt (fun u : ℝ × ProfilePoint => free (physicalBlocks u.1) u.2) (a,x) :=
  (physical_charts_smooth ha x).1.continuousAt

private theorem node_path_cont {c : ℝ} {g : ℝ → RowArray} (cg : ContinuousAt g c) (i : Fin 677) :
    ContinuousAt (fun a => nodes (g a) i) c := by
  have ev : Continuous (fun w : Domain => nodes w.2 i) :=
    (continuous_apply i).comp nodes_joint_smooth.continuous
  exact ev.continuousAt.comp (continuousAt_id.prodMk cg)

private theorem limit_along_graph {A Y Z : Type*} [TopologicalSpace A] [TopologicalSpace Y]
    [TopologicalSpace Z] (F : A × Y → Z) (h : A → Y) (c : A) (y : Y)
    (ini : h c=y) (cf : ContinuousAt F (c,y)) (ch : ContinuousAt h c) :
    Tendsto (fun t => F (t,h t)) (𝓝 c) (𝓝 (F (c,y))) := by
  subst y
  exact cf.tendsto.comp (continuousAt_id.prodMk ch).tendsto

theorem certified_label_tendsto {c : ℝ} (hc : 0<c) {g : ℝ → RowArray} {z : RowArray}
    (init : g c=z) (cg : ContinuousAt g c) (i : Fin 677) :
    Tendsto (fun a => free (physicalBlocks a) (nodes (g a) i)) (𝓝 c)
      (𝓝 (free (physicalBlocks c) (nodes z i))) :=
  limit_along_graph (fun w : ℝ × ProfilePoint => free (physicalBlocks w.1) w.2)
    (fun t => nodes (g t) i) c (nodes z i) (congrArg (fun y => nodes y i) init)
    (eval_free hc (nodes z i)) (node_path_cont cg i)

#print axioms certified_label_tendsto
end HopfSpec.MixedReport.Parametric
