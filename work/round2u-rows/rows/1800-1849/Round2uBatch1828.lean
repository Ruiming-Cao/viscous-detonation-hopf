import Round2uBatch1828P0
import Round2uBatch1828P1
import Round2uBatch1828P2
import Round2uBatch1828P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1828S0N1536 : Budget r1828Packed 1828 r1828Den 0 1536 96 := @join r1828Packed 1828 r1828Den 0 768 768 48 48 r1828Part0 r1828Part1
private theorem r1828S1536N1172 : Budget r1828Packed 1828 r1828Den 1536 1172 372 := @join r1828Packed 1828 r1828Den 1536 768 404 347 25 r1828Part2 r1828Part3
private theorem r1828S0N2708 : Budget r1828Packed 1828 r1828Den 0 2708 468 := @join r1828Packed 1828 r1828Den 0 1536 1172 96 372 r1828S0N1536 r1828S1536N1172
theorem r1828 : (∑ j : Row, |coeff 1828 j|) ≤ 8/10^11 :=
  close_row 1828 (p:=r1828Packed) (d:=r1828Den) (b:=468) r1828Bits r1828Scale (by decide) r1828S0N2708
#print axioms r1828
end HopfSpec.MixedReport.FrozenRows.RowBatch
