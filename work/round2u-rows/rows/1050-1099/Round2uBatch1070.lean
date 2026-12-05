import Round2uBatch1070P0
import Round2uBatch1070P1
import Round2uBatch1070P2
import Round2uBatch1070P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1070S0N1536 : Budget r1070Packed 1070 r1070Den 0 1536 1636 := @join r1070Packed 1070 r1070Den 0 768 768 48 1588 r1070Part0 r1070Part1
private theorem r1070S1536N1172 : Budget r1070Packed 1070 r1070Den 1536 1172 2322 := @join r1070Packed 1070 r1070Den 1536 768 404 2297 25 r1070Part2 r1070Part3
private theorem r1070S0N2708 : Budget r1070Packed 1070 r1070Den 0 2708 3958 := @join r1070Packed 1070 r1070Den 0 1536 1172 1636 2322 r1070S0N1536 r1070S1536N1172
theorem r1070 : (∑ j : Row, |coeff 1070 j|) ≤ 8/10^11 :=
  close_row 1070 (p:=r1070Packed) (d:=r1070Den) (b:=3958) r1070Bits r1070Scale (by decide) r1070S0N2708
#print axioms r1070
end HopfSpec.MixedReport.FrozenRows.RowBatch
