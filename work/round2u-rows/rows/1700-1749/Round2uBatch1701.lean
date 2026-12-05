import Round2uBatch1701P0
import Round2uBatch1701P1
import Round2uBatch1701P2
import Round2uBatch1701P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1701S0N1536 : Budget r1701Packed 1701 r1701Den 0 1536 96 := @join r1701Packed 1701 r1701Den 0 768 768 48 48 r1701Part0 r1701Part1
private theorem r1701S1536N1172 : Budget r1701Packed 1701 r1701Den 1536 1172 991 := @join r1701Packed 1701 r1701Den 1536 768 404 966 25 r1701Part2 r1701Part3
private theorem r1701S0N2708 : Budget r1701Packed 1701 r1701Den 0 2708 1087 := @join r1701Packed 1701 r1701Den 0 1536 1172 96 991 r1701S0N1536 r1701S1536N1172
theorem r1701 : (∑ j : Row, |coeff 1701 j|) ≤ 8/10^11 :=
  close_row 1701 (p:=r1701Packed) (d:=r1701Den) (b:=1087) r1701Bits r1701Scale (by decide) r1701S0N2708
#print axioms r1701
end HopfSpec.MixedReport.FrozenRows.RowBatch
