import Round2uBatch1515P0
import Round2uBatch1515P1
import Round2uBatch1515P2
import Round2uBatch1515P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1515S0N1536 : Budget r1515Packed 1515 r1515Den 0 1536 133 := @join r1515Packed 1515 r1515Den 0 768 768 48 85 r1515Part0 r1515Part1
private theorem r1515S1536N1172 : Budget r1515Packed 1515 r1515Den 1536 1172 833 := @join r1515Packed 1515 r1515Den 1536 768 404 808 25 r1515Part2 r1515Part3
private theorem r1515S0N2708 : Budget r1515Packed 1515 r1515Den 0 2708 966 := @join r1515Packed 1515 r1515Den 0 1536 1172 133 833 r1515S0N1536 r1515S1536N1172
theorem r1515 : (∑ j : Row, |coeff 1515 j|) ≤ 8/10^11 :=
  close_row 1515 (p:=r1515Packed) (d:=r1515Den) (b:=966) r1515Bits r1515Scale (by decide) r1515S0N2708
#print axioms r1515
end HopfSpec.MixedReport.FrozenRows.RowBatch
