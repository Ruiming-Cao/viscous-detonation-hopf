import Round2uBatch1739P0
import Round2uBatch1739P1
import Round2uBatch1739P2
import Round2uBatch1739P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1739S0N1536 : Budget r1739Packed 1739 r1739Den 0 1536 96 := @join r1739Packed 1739 r1739Den 0 768 768 48 48 r1739Part0 r1739Part1
private theorem r1739S1536N1172 : Budget r1739Packed 1739 r1739Den 1536 1172 622 := @join r1739Packed 1739 r1739Den 1536 768 404 597 25 r1739Part2 r1739Part3
private theorem r1739S0N2708 : Budget r1739Packed 1739 r1739Den 0 2708 718 := @join r1739Packed 1739 r1739Den 0 1536 1172 96 622 r1739S0N1536 r1739S1536N1172
theorem r1739 : (∑ j : Row, |coeff 1739 j|) ≤ 8/10^11 :=
  close_row 1739 (p:=r1739Packed) (d:=r1739Den) (b:=718) r1739Bits r1739Scale (by decide) r1739S0N2708
#print axioms r1739
end HopfSpec.MixedReport.FrozenRows.RowBatch
