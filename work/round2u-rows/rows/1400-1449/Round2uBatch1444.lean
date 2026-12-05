import Round2uBatch1444P0
import Round2uBatch1444P1
import Round2uBatch1444P2
import Round2uBatch1444P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1444S0N1536 : Budget r1444Packed 1444 r1444Den 0 1536 192 := @join r1444Packed 1444 r1444Den 0 768 768 48 144 r1444Part0 r1444Part1
private theorem r1444S1536N1172 : Budget r1444Packed 1444 r1444Den 1536 1172 578 := @join r1444Packed 1444 r1444Den 1536 768 404 553 25 r1444Part2 r1444Part3
private theorem r1444S0N2708 : Budget r1444Packed 1444 r1444Den 0 2708 770 := @join r1444Packed 1444 r1444Den 0 1536 1172 192 578 r1444S0N1536 r1444S1536N1172
theorem r1444 : (∑ j : Row, |coeff 1444 j|) ≤ 8/10^11 :=
  close_row 1444 (p:=r1444Packed) (d:=r1444Den) (b:=770) r1444Bits r1444Scale (by decide) r1444S0N2708
#print axioms r1444
end HopfSpec.MixedReport.FrozenRows.RowBatch
