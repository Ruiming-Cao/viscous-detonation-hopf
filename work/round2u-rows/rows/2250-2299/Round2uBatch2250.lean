import Round2uBatch2250P0
import Round2uBatch2250P1
import Round2uBatch2250P2
import Round2uBatch2250P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2250S0N1536 : Budget r2250Packed 2250 r2250Den 0 1536 96 := @join r2250Packed 2250 r2250Den 0 768 768 48 48 r2250Part0 r2250Part1
private theorem r2250S1536N1172 : Budget r2250Packed 2250 r2250Den 1536 1172 234 := @join r2250Packed 2250 r2250Den 1536 768 404 156 78 r2250Part2 r2250Part3
private theorem r2250S0N2708 : Budget r2250Packed 2250 r2250Den 0 2708 330 := @join r2250Packed 2250 r2250Den 0 1536 1172 96 234 r2250S0N1536 r2250S1536N1172
theorem r2250 : (∑ j : Row, |coeff 2250 j|) ≤ 8/10^11 :=
  close_row 2250 (p:=r2250Packed) (d:=r2250Den) (b:=330) r2250Bits r2250Scale (by decide) r2250S0N2708
#print axioms r2250
end HopfSpec.MixedReport.FrozenRows.RowBatch
