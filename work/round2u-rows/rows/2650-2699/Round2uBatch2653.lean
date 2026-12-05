import Round2uBatch2653P0
import Round2uBatch2653P1
import Round2uBatch2653P2
import Round2uBatch2653P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2653S0N1536 : Budget r2653Packed 2653 r2653Den 0 1536 96 := @join r2653Packed 2653 r2653Den 0 768 768 48 48 r2653Part0 r2653Part1
private theorem r2653S1536N1172 : Budget r2653Packed 2653 r2653Den 1536 1172 1228 := @join r2653Packed 2653 r2653Den 1536 768 404 48 1180 r2653Part2 r2653Part3
private theorem r2653S0N2708 : Budget r2653Packed 2653 r2653Den 0 2708 1324 := @join r2653Packed 2653 r2653Den 0 1536 1172 96 1228 r2653S0N1536 r2653S1536N1172
theorem r2653 : (∑ j : Row, |coeff 2653 j|) ≤ 8/10^11 :=
  close_row 2653 (p:=r2653Packed) (d:=r2653Den) (b:=1324) r2653Bits r2653Scale (by decide) r2653S0N2708
#print axioms r2653
end HopfSpec.MixedReport.FrozenRows.RowBatch
