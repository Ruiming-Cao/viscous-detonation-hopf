import Round2uBatch2447P0
import Round2uBatch2447P1
import Round2uBatch2447P2
import Round2uBatch2447P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2447S0N1536 : Budget r2447Packed 2447 r2447Den 0 1536 96 := @join r2447Packed 2447 r2447Den 0 768 768 48 48 r2447Part0 r2447Part1
private theorem r2447S1536N1172 : Budget r2447Packed 2447 r2447Den 1536 1172 1432 := @join r2447Packed 2447 r2447Den 1536 768 404 48 1384 r2447Part2 r2447Part3
private theorem r2447S0N2708 : Budget r2447Packed 2447 r2447Den 0 2708 1528 := @join r2447Packed 2447 r2447Den 0 1536 1172 96 1432 r2447S0N1536 r2447S1536N1172
theorem r2447 : (∑ j : Row, |coeff 2447 j|) ≤ 8/10^11 :=
  close_row 2447 (p:=r2447Packed) (d:=r2447Den) (b:=1528) r2447Bits r2447Scale (by decide) r2447S0N2708
#print axioms r2447
end HopfSpec.MixedReport.FrozenRows.RowBatch
