import Round2uBatch1866P0
import Round2uBatch1866P1
import Round2uBatch1866P2
import Round2uBatch1866P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1866S0N1536 : Budget r1866Packed 1866 r1866Den 0 1536 96 := @join r1866Packed 1866 r1866Den 0 768 768 48 48 r1866Part0 r1866Part1
private theorem r1866S1536N1172 : Budget r1866Packed 1866 r1866Den 1536 1172 1297 := @join r1866Packed 1866 r1866Den 1536 768 404 1272 25 r1866Part2 r1866Part3
private theorem r1866S0N2708 : Budget r1866Packed 1866 r1866Den 0 2708 1393 := @join r1866Packed 1866 r1866Den 0 1536 1172 96 1297 r1866S0N1536 r1866S1536N1172
theorem r1866 : (∑ j : Row, |coeff 1866 j|) ≤ 8/10^11 :=
  close_row 1866 (p:=r1866Packed) (d:=r1866Den) (b:=1393) r1866Bits r1866Scale (by decide) r1866S0N2708
#print axioms r1866
end HopfSpec.MixedReport.FrozenRows.RowBatch
