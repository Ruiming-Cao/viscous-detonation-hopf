import Round2uBatch1457P0
import Round2uBatch1457P1
import Round2uBatch1457P2
import Round2uBatch1457P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1457S0N1536 : Budget r1457Packed 1457 r1457Den 0 1536 211 := @join r1457Packed 1457 r1457Den 0 768 768 48 163 r1457Part0 r1457Part1
private theorem r1457S1536N1172 : Budget r1457Packed 1457 r1457Den 1536 1172 1448 := @join r1457Packed 1457 r1457Den 1536 768 404 1423 25 r1457Part2 r1457Part3
private theorem r1457S0N2708 : Budget r1457Packed 1457 r1457Den 0 2708 1659 := @join r1457Packed 1457 r1457Den 0 1536 1172 211 1448 r1457S0N1536 r1457S1536N1172
theorem r1457 : (∑ j : Row, |coeff 1457 j|) ≤ 8/10^11 :=
  close_row 1457 (p:=r1457Packed) (d:=r1457Den) (b:=1659) r1457Bits r1457Scale (by decide) r1457S0N2708
#print axioms r1457
end HopfSpec.MixedReport.FrozenRows.RowBatch
