import Round2uBatch2367P0
import Round2uBatch2367P1
import Round2uBatch2367P2
import Round2uBatch2367P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2367S0N1536 : Budget r2367Packed 2367 r2367Den 0 1536 96 := @join r2367Packed 2367 r2367Den 0 768 768 48 48 r2367Part0 r2367Part1
private theorem r2367S1536N1172 : Budget r2367Packed 2367 r2367Den 1536 1172 370 := @join r2367Packed 2367 r2367Den 1536 768 404 48 322 r2367Part2 r2367Part3
private theorem r2367S0N2708 : Budget r2367Packed 2367 r2367Den 0 2708 466 := @join r2367Packed 2367 r2367Den 0 1536 1172 96 370 r2367S0N1536 r2367S1536N1172
theorem r2367 : (∑ j : Row, |coeff 2367 j|) ≤ 8/10^11 :=
  close_row 2367 (p:=r2367Packed) (d:=r2367Den) (b:=466) r2367Bits r2367Scale (by decide) r2367S0N2708
#print axioms r2367
end HopfSpec.MixedReport.FrozenRows.RowBatch
