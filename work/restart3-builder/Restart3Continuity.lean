import Round2adPhysical
noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes
private theorem graph_comp_limit {A Y Z T : Type*} [TopologicalSpace A] [TopologicalSpace Y]
    [TopologicalSpace Z] [TopologicalSpace T]
    (g : A → Y) (N : A × Y → Z) (F : Z → T) (a : A) (z : Y)
    (init : g a=z) (cg : ContinuousAt g a) (cn : ContinuousAt N (a,z))
    (cf : ContinuousAt F (N (a,z))) :
    Tendsto (fun t => F (N (t,g t))) (𝓝 a) (𝓝 (F (N (a,z)))) := by
  subst z
  exact cf.tendsto.comp (cn.tendsto.comp (continuousAt_id.prodMk cg).tendsto)

theorem path_label_cont {g : ℝ → RowArray} {z : RowArray}
    (init : g leftParam=z) (cg : ContinuousAt g leftParam) :
    Tendsto (fun a => free (physicalBlocks a) (nodes (g a) 0)) (𝓝 leftParam)
      (𝓝 (free baseBlocks (nodes z 0))) :=
  graph_comp_limit g (fun w : Domain => (w.1,nodes w.2 0))
    (fun w : ℝ × ProfilePoint => free (physicalBlocks w.1) w.2) leftParam z init cg
    (node_pair_strict 0 (leftParam,z)).continuousAt
    (physical_free_strict (a:=leftParam) (by norm_num [leftParam]) (nodes z 0)).continuousAt

#print axioms path_label_cont
end HopfSpec.MixedReport.Parametric
