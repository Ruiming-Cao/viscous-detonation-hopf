import Round2uBatch0115P0
import Round2uBatch0115P1
import Round2uBatch0115P2
import Round2uBatch0115P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0115S0N1536 : Budget r0115Packed 115 r0115Den 0 1536 1452 := @join r0115Packed 115 r0115Den 0 768 768 666 786 r0115Part0 r0115Part1
private theorem r0115S1536N1172 : Budget r0115Packed 115 r0115Den 1536 1172 781 := @join r0115Packed 115 r0115Den 1536 768 404 756 25 r0115Part2 r0115Part3
private theorem r0115S0N2708 : Budget r0115Packed 115 r0115Den 0 2708 2233 := @join r0115Packed 115 r0115Den 0 1536 1172 1452 781 r0115S0N1536 r0115S1536N1172
theorem r0115 : (∑ j : Row, |coeff 115 j|) ≤ 8/10^11 :=
  close_row 115 (p:=r0115Packed) (d:=r0115Den) (b:=2233) r0115Bits r0115Scale (by decide) r0115S0N2708
#print axioms r0115
end HopfSpec.MixedReport.FrozenRows.RowBatch
