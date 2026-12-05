import Round2uBatch2265P0
import Round2uBatch2265P1
import Round2uBatch2265P2
import Round2uBatch2265P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2265S0N1536 : Budget r2265Packed 2265 r2265Den 0 1536 96 := @join r2265Packed 2265 r2265Den 0 768 768 48 48 r2265Part0 r2265Part1
private theorem r2265S1536N1172 : Budget r2265Packed 2265 r2265Den 1536 1172 183 := @join r2265Packed 2265 r2265Den 1536 768 404 112 71 r2265Part2 r2265Part3
private theorem r2265S0N2708 : Budget r2265Packed 2265 r2265Den 0 2708 279 := @join r2265Packed 2265 r2265Den 0 1536 1172 96 183 r2265S0N1536 r2265S1536N1172
theorem r2265 : (∑ j : Row, |coeff 2265 j|) ≤ 8/10^11 :=
  close_row 2265 (p:=r2265Packed) (d:=r2265Den) (b:=279) r2265Bits r2265Scale (by decide) r2265S0N2708
#print axioms r2265
end HopfSpec.MixedReport.FrozenRows.RowBatch
