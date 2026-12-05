import Round2uBatch1487P0
import Round2uBatch1487P1
import Round2uBatch1487P2
import Round2uBatch1487P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1487S0N1536 : Budget r1487Packed 1487 r1487Den 0 1536 188 := @join r1487Packed 1487 r1487Den 0 768 768 48 140 r1487Part0 r1487Part1
private theorem r1487S1536N1172 : Budget r1487Packed 1487 r1487Den 1536 1172 824 := @join r1487Packed 1487 r1487Den 1536 768 404 799 25 r1487Part2 r1487Part3
private theorem r1487S0N2708 : Budget r1487Packed 1487 r1487Den 0 2708 1012 := @join r1487Packed 1487 r1487Den 0 1536 1172 188 824 r1487S0N1536 r1487S1536N1172
theorem r1487 : (∑ j : Row, |coeff 1487 j|) ≤ 8/10^11 :=
  close_row 1487 (p:=r1487Packed) (d:=r1487Den) (b:=1012) r1487Bits r1487Scale (by decide) r1487S0N2708
#print axioms r1487
end HopfSpec.MixedReport.FrozenRows.RowBatch
