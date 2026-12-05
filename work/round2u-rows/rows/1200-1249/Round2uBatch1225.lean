import Round2uBatch1225P0
import Round2uBatch1225P1
import Round2uBatch1225P2
import Round2uBatch1225P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1225S0N1536 : Budget r1225Packed 1225 r1225Den 0 1536 675 := @join r1225Packed 1225 r1225Den 0 768 768 48 627 r1225Part0 r1225Part1
private theorem r1225S1536N1172 : Budget r1225Packed 1225 r1225Den 1536 1172 1376 := @join r1225Packed 1225 r1225Den 1536 768 404 1351 25 r1225Part2 r1225Part3
private theorem r1225S0N2708 : Budget r1225Packed 1225 r1225Den 0 2708 2051 := @join r1225Packed 1225 r1225Den 0 1536 1172 675 1376 r1225S0N1536 r1225S1536N1172
theorem r1225 : (∑ j : Row, |coeff 1225 j|) ≤ 8/10^11 :=
  close_row 1225 (p:=r1225Packed) (d:=r1225Den) (b:=2051) r1225Bits r1225Scale (by decide) r1225S0N2708
#print axioms r1225
end HopfSpec.MixedReport.FrozenRows.RowBatch
