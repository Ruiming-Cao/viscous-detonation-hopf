import Round2uBatch2365P0
import Round2uBatch2365P1
import Round2uBatch2365P2
import Round2uBatch2365P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2365S0N1536 : Budget r2365Packed 2365 r2365Den 0 1536 96 := @join r2365Packed 2365 r2365Den 0 768 768 48 48 r2365Part0 r2365Part1
private theorem r2365S1536N1172 : Budget r2365Packed 2365 r2365Den 1536 1172 618 := @join r2365Packed 2365 r2365Den 1536 768 404 48 570 r2365Part2 r2365Part3
private theorem r2365S0N2708 : Budget r2365Packed 2365 r2365Den 0 2708 714 := @join r2365Packed 2365 r2365Den 0 1536 1172 96 618 r2365S0N1536 r2365S1536N1172
theorem r2365 : (∑ j : Row, |coeff 2365 j|) ≤ 8/10^11 :=
  close_row 2365 (p:=r2365Packed) (d:=r2365Den) (b:=714) r2365Bits r2365Scale (by decide) r2365S0N2708
#print axioms r2365
end HopfSpec.MixedReport.FrozenRows.RowBatch
