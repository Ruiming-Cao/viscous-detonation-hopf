import Round2uBatch1177P0
import Round2uBatch1177P1
import Round2uBatch1177P2
import Round2uBatch1177P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1177S0N1536 : Budget r1177Packed 1177 r1177Den 0 1536 766 := @join r1177Packed 1177 r1177Den 0 768 768 48 718 r1177Part0 r1177Part1
private theorem r1177S1536N1172 : Budget r1177Packed 1177 r1177Den 1536 1172 1332 := @join r1177Packed 1177 r1177Den 1536 768 404 1307 25 r1177Part2 r1177Part3
private theorem r1177S0N2708 : Budget r1177Packed 1177 r1177Den 0 2708 2098 := @join r1177Packed 1177 r1177Den 0 1536 1172 766 1332 r1177S0N1536 r1177S1536N1172
theorem r1177 : (∑ j : Row, |coeff 1177 j|) ≤ 8/10^11 :=
  close_row 1177 (p:=r1177Packed) (d:=r1177Den) (b:=2098) r1177Bits r1177Scale (by decide) r1177S0N2708
#print axioms r1177
end HopfSpec.MixedReport.FrozenRows.RowBatch
