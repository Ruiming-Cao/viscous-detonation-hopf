import Round2uBatch2135P0
import Round2uBatch2135P1
import Round2uBatch2135P2
import Round2uBatch2135P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2135S0N1536 : Budget r2135Packed 2135 r2135Den 0 1536 96 := @join r2135Packed 2135 r2135Den 0 768 768 48 48 r2135Part0 r2135Part1
private theorem r2135S1536N1172 : Budget r2135Packed 2135 r2135Den 1536 1172 180 := @join r2135Packed 2135 r2135Den 1536 768 404 155 25 r2135Part2 r2135Part3
private theorem r2135S0N2708 : Budget r2135Packed 2135 r2135Den 0 2708 276 := @join r2135Packed 2135 r2135Den 0 1536 1172 96 180 r2135S0N1536 r2135S1536N1172
theorem r2135 : (∑ j : Row, |coeff 2135 j|) ≤ 8/10^11 :=
  close_row 2135 (p:=r2135Packed) (d:=r2135Den) (b:=276) r2135Bits r2135Scale (by decide) r2135S0N2708
#print axioms r2135
end HopfSpec.MixedReport.FrozenRows.RowBatch
