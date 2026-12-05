import Round2uBatch1683P0
import Round2uBatch1683P1
import Round2uBatch1683P2
import Round2uBatch1683P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1683S0N1536 : Budget r1683Packed 1683 r1683Den 0 1536 96 := @join r1683Packed 1683 r1683Den 0 768 768 48 48 r1683Part0 r1683Part1
private theorem r1683S1536N1172 : Budget r1683Packed 1683 r1683Den 1536 1172 648 := @join r1683Packed 1683 r1683Den 1536 768 404 623 25 r1683Part2 r1683Part3
private theorem r1683S0N2708 : Budget r1683Packed 1683 r1683Den 0 2708 744 := @join r1683Packed 1683 r1683Den 0 1536 1172 96 648 r1683S0N1536 r1683S1536N1172
theorem r1683 : (∑ j : Row, |coeff 1683 j|) ≤ 8/10^11 :=
  close_row 1683 (p:=r1683Packed) (d:=r1683Den) (b:=744) r1683Bits r1683Scale (by decide) r1683S0N2708
#print axioms r1683
end HopfSpec.MixedReport.FrozenRows.RowBatch
