import Round2uBatch2269P0
import Round2uBatch2269P1
import Round2uBatch2269P2
import Round2uBatch2269P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2269S0N1536 : Budget r2269Packed 2269 r2269Den 0 1536 96 := @join r2269Packed 2269 r2269Den 0 768 768 48 48 r2269Part0 r2269Part1
private theorem r2269S1536N1172 : Budget r2269Packed 2269 r2269Den 1536 1172 187 := @join r2269Packed 2269 r2269Den 1536 768 404 115 72 r2269Part2 r2269Part3
private theorem r2269S0N2708 : Budget r2269Packed 2269 r2269Den 0 2708 283 := @join r2269Packed 2269 r2269Den 0 1536 1172 96 187 r2269S0N1536 r2269S1536N1172
theorem r2269 : (∑ j : Row, |coeff 2269 j|) ≤ 8/10^11 :=
  close_row 2269 (p:=r2269Packed) (d:=r2269Den) (b:=283) r2269Bits r2269Scale (by decide) r2269S0N2708
#print axioms r2269
end HopfSpec.MixedReport.FrozenRows.RowBatch
