import Round2uBatch1824P0
import Round2uBatch1824P1
import Round2uBatch1824P2
import Round2uBatch1824P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1824S0N1536 : Budget r1824Packed 1824 r1824Den 0 1536 96 := @join r1824Packed 1824 r1824Den 0 768 768 48 48 r1824Part0 r1824Part1
private theorem r1824S1536N1172 : Budget r1824Packed 1824 r1824Den 1536 1172 365 := @join r1824Packed 1824 r1824Den 1536 768 404 340 25 r1824Part2 r1824Part3
private theorem r1824S0N2708 : Budget r1824Packed 1824 r1824Den 0 2708 461 := @join r1824Packed 1824 r1824Den 0 1536 1172 96 365 r1824S0N1536 r1824S1536N1172
theorem r1824 : (∑ j : Row, |coeff 1824 j|) ≤ 8/10^11 :=
  close_row 1824 (p:=r1824Packed) (d:=r1824Den) (b:=461) r1824Bits r1824Scale (by decide) r1824S0N2708
#print axioms r1824
end HopfSpec.MixedReport.FrozenRows.RowBatch
