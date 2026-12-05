import Round2uBatch1019P0
import Round2uBatch1019P1
import Round2uBatch1019P2
import Round2uBatch1019P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1019S0N1536 : Budget r1019Packed 1019 r1019Den 0 1536 595 := @join r1019Packed 1019 r1019Den 0 768 768 48 547 r1019Part0 r1019Part1
private theorem r1019S1536N1172 : Budget r1019Packed 1019 r1019Den 1536 1172 748 := @join r1019Packed 1019 r1019Den 1536 768 404 723 25 r1019Part2 r1019Part3
private theorem r1019S0N2708 : Budget r1019Packed 1019 r1019Den 0 2708 1343 := @join r1019Packed 1019 r1019Den 0 1536 1172 595 748 r1019S0N1536 r1019S1536N1172
theorem r1019 : (∑ j : Row, |coeff 1019 j|) ≤ 8/10^11 :=
  close_row 1019 (p:=r1019Packed) (d:=r1019Den) (b:=1343) r1019Bits r1019Scale (by decide) r1019S0N2708
#print axioms r1019
end HopfSpec.MixedReport.FrozenRows.RowBatch
