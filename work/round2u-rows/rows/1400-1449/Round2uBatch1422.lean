import Round2uBatch1422P0
import Round2uBatch1422P1
import Round2uBatch1422P2
import Round2uBatch1422P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1422S0N1536 : Budget r1422Packed 1422 r1422Den 0 1536 535 := @join r1422Packed 1422 r1422Den 0 768 768 48 487 r1422Part0 r1422Part1
private theorem r1422S1536N1172 : Budget r1422Packed 1422 r1422Den 1536 1172 2317 := @join r1422Packed 1422 r1422Den 1536 768 404 2291 26 r1422Part2 r1422Part3
private theorem r1422S0N2708 : Budget r1422Packed 1422 r1422Den 0 2708 2852 := @join r1422Packed 1422 r1422Den 0 1536 1172 535 2317 r1422S0N1536 r1422S1536N1172
theorem r1422 : (∑ j : Row, |coeff 1422 j|) ≤ 8/10^11 :=
  close_row 1422 (p:=r1422Packed) (d:=r1422Den) (b:=2852) r1422Bits r1422Scale (by decide) r1422S0N2708
#print axioms r1422
end HopfSpec.MixedReport.FrozenRows.RowBatch
