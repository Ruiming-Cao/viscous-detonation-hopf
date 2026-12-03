import Round2tPanelNodes
import Round2tSound
import Round2tPanelAnchors
import Round2tPanelFirst

noncomputable section
open Set Metric
namespace HopfSpec.HotPoly
open PanelIgnition Round2sNodes

theorem panel_activation (j : Fin 16) {t : ℝ} (ht : t∈Icc 0 (1/64)) :
    |value (panel j).e t - ignition leftParam ((point (panel j) t) 1)|≤1/10^25 := by
  change |PanelIgnition.scaled (panel j).e (arg t) - ignition leftParam (freshEnergy+PanelIgnition.scaled (panel j).b (arg t))|≤_
  fin_cases j
  · exact hot_sound ignition00 anchor00 (arg_bound ht)
  · exact hot_sound ignition01 anchor01 (arg_bound ht)
  · exact hot_sound ignition02 anchor02 (arg_bound ht)
  · exact hot_sound ignition03 anchor03 (arg_bound ht)
  · exact hot_sound ignition04 anchor04 (arg_bound ht)
  · exact hot_sound ignition05 anchor05 (arg_bound ht)
  · exact hot_sound ignition06 anchor06 (arg_bound ht)
  · exact hot_sound ignition07 anchor07 (arg_bound ht)
  · exact hot_sound ignition08 anchor08 (arg_bound ht)
  · exact hot_sound ignition09 anchor09 (arg_bound ht)
  · exact cold_sound ignition10 (arg_bound ht)
  · exact cold_sound ignition11 (arg_bound ht)
  · exact cold_sound ignition12 (arg_bound ht)
  · exact cold_sound ignition13 (arg_bound ht)
  · exact cold_sound ignition14 (arg_bound ht)
  · exact cold_sound ignition15 (arg_bound ht)

theorem panel_links (j : Fin 15) : ‖point (panel j.castSucc) (1/64)-point (panel j.succ) 0‖≤1/10^32 := by
  rw [end_value _ 1 _ (by norm_num [arg]),end_value _ (-1) _ (by norm_num [arg])]
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1/10^32)).mpr
  intro k
  change |((endpointQ (panel j.castSucc) 1 k : ℚ):ℝ) - ((endpointQ (panel j.succ) (-1) k : ℚ):ℝ)|≤_
  have h := Rat.cast_le (K:=ℝ) |>.mpr (panel_linkQ j k)
  push_cast at h; exact h

theorem first_panel_jump (k : Fin 4) :
    |MixedReport.physicalEndpoints (MixedReport.fourArc 0) (MixedReport.nodes 0 (MixedReport.fourArc 0).castSucc) k-
      MixedReport.nodes 0 (MixedReport.fourArc 0).succ k-(MixedReport.LastRow.mid 0 k:ℝ)| ≤ 1/10^18 :=
  MixedReport.first_jump_of_panels_full (fun j => point (panel j)) (fun j => slope (panel j))
    (fun j t _ => (point_deriv _ t).hasDerivWithinAt) (fun j _ ht => physical_window (panel_data j) ht)
    (end_value _ (-1) _ (by norm_num [arg])) (end_value _ 1 _ (by norm_num [arg])) panel_links
    panel_initial panel_terminal (fun j _ ht => true_residual (panel_data j) ht (panel_activation j ht)) k

#print axioms first_panel_jump
end HopfSpec.HotPoly
