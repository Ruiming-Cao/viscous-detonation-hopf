import Round2uBatch1697P0
import Round2uBatch1697P1
import Round2uBatch1697P2
import Round2uBatch1697P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1697S0N1536 : Budget r1697Packed 1697 r1697Den 0 1536 96 := @join r1697Packed 1697 r1697Den 0 768 768 48 48 r1697Part0 r1697Part1
private theorem r1697S1536N1172 : Budget r1697Packed 1697 r1697Den 1536 1172 1085 := @join r1697Packed 1697 r1697Den 1536 768 404 1060 25 r1697Part2 r1697Part3
private theorem r1697S0N2708 : Budget r1697Packed 1697 r1697Den 0 2708 1181 := @join r1697Packed 1697 r1697Den 0 1536 1172 96 1085 r1697S0N1536 r1697S1536N1172
theorem r1697 : (∑ j : Row, |coeff 1697 j|) ≤ 8/10^11 :=
  close_row 1697 (p:=r1697Packed) (d:=r1697Den) (b:=1181) r1697Bits r1697Scale (by decide) r1697S0N2708
#print axioms r1697
end HopfSpec.MixedReport.FrozenRows.RowBatch
