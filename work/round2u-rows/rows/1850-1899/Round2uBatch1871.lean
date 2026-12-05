import Round2uBatch1871P0
import Round2uBatch1871P1
import Round2uBatch1871P2
import Round2uBatch1871P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1871S0N1536 : Budget r1871Packed 1871 r1871Den 0 1536 96 := @join r1871Packed 1871 r1871Den 0 768 768 48 48 r1871Part0 r1871Part1
private theorem r1871S1536N1172 : Budget r1871Packed 1871 r1871Den 1536 1172 471 := @join r1871Packed 1871 r1871Den 1536 768 404 446 25 r1871Part2 r1871Part3
private theorem r1871S0N2708 : Budget r1871Packed 1871 r1871Den 0 2708 567 := @join r1871Packed 1871 r1871Den 0 1536 1172 96 471 r1871S0N1536 r1871S1536N1172
theorem r1871 : (∑ j : Row, |coeff 1871 j|) ≤ 8/10^11 :=
  close_row 1871 (p:=r1871Packed) (d:=r1871Den) (b:=567) r1871Bits r1871Scale (by decide) r1871S0N2708
#print axioms r1871
end HopfSpec.MixedReport.FrozenRows.RowBatch
