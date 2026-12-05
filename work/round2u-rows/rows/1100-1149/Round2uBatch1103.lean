import Round2uBatch1103P0
import Round2uBatch1103P1
import Round2uBatch1103P2
import Round2uBatch1103P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1103S0N1536 : Budget r1103Packed 1103 r1103Den 0 1536 508 := @join r1103Packed 1103 r1103Den 0 768 768 48 460 r1103Part0 r1103Part1
private theorem r1103S1536N1172 : Budget r1103Packed 1103 r1103Den 1536 1172 795 := @join r1103Packed 1103 r1103Den 1536 768 404 770 25 r1103Part2 r1103Part3
private theorem r1103S0N2708 : Budget r1103Packed 1103 r1103Den 0 2708 1303 := @join r1103Packed 1103 r1103Den 0 1536 1172 508 795 r1103S0N1536 r1103S1536N1172
theorem r1103 : (∑ j : Row, |coeff 1103 j|) ≤ 8/10^11 :=
  close_row 1103 (p:=r1103Packed) (d:=r1103Den) (b:=1303) r1103Bits r1103Scale (by decide) r1103S0N2708
#print axioms r1103
end HopfSpec.MixedReport.FrozenRows.RowBatch
