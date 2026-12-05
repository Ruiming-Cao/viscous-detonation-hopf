import Round2uBatch1002P0
import Round2uBatch1002P1
import Round2uBatch1002P2
import Round2uBatch1002P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1002S0N1536 : Budget r1002Packed 1002 r1002Den 0 1536 1791 := @join r1002Packed 1002 r1002Den 0 768 768 48 1743 r1002Part0 r1002Part1
private theorem r1002S1536N1172 : Budget r1002Packed 1002 r1002Den 1536 1172 2313 := @join r1002Packed 1002 r1002Den 1536 768 404 2286 27 r1002Part2 r1002Part3
private theorem r1002S0N2708 : Budget r1002Packed 1002 r1002Den 0 2708 4104 := @join r1002Packed 1002 r1002Den 0 1536 1172 1791 2313 r1002S0N1536 r1002S1536N1172
theorem r1002 : (∑ j : Row, |coeff 1002 j|) ≤ 8/10^11 :=
  close_row 1002 (p:=r1002Packed) (d:=r1002Den) (b:=4104) r1002Bits r1002Scale (by decide) r1002S0N2708
#print axioms r1002
end HopfSpec.MixedReport.FrozenRows.RowBatch
