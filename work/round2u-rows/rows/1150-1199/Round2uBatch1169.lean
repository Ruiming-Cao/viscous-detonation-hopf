import Round2uBatch1169P0
import Round2uBatch1169P1
import Round2uBatch1169P2
import Round2uBatch1169P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1169S0N1536 : Budget r1169Packed 1169 r1169Den 0 1536 800 := @join r1169Packed 1169 r1169Den 0 768 768 48 752 r1169Part0 r1169Part1
private theorem r1169S1536N1172 : Budget r1169Packed 1169 r1169Den 1536 1172 1427 := @join r1169Packed 1169 r1169Den 1536 768 404 1402 25 r1169Part2 r1169Part3
private theorem r1169S0N2708 : Budget r1169Packed 1169 r1169Den 0 2708 2227 := @join r1169Packed 1169 r1169Den 0 1536 1172 800 1427 r1169S0N1536 r1169S1536N1172
theorem r1169 : (∑ j : Row, |coeff 1169 j|) ≤ 8/10^11 :=
  close_row 1169 (p:=r1169Packed) (d:=r1169Den) (b:=2227) r1169Bits r1169Scale (by decide) r1169S0N2708
#print axioms r1169
end HopfSpec.MixedReport.FrozenRows.RowBatch
