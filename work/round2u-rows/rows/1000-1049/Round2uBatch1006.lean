import Round2uBatch1006P0
import Round2uBatch1006P1
import Round2uBatch1006P2
import Round2uBatch1006P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1006S0N1536 : Budget r1006Packed 1006 r1006Den 0 1536 1710 := @join r1006Packed 1006 r1006Den 0 768 768 48 1662 r1006Part0 r1006Part1
private theorem r1006S1536N1172 : Budget r1006Packed 1006 r1006Den 1536 1172 2401 := @join r1006Packed 1006 r1006Den 1536 768 404 2376 25 r1006Part2 r1006Part3
private theorem r1006S0N2708 : Budget r1006Packed 1006 r1006Den 0 2708 4111 := @join r1006Packed 1006 r1006Den 0 1536 1172 1710 2401 r1006S0N1536 r1006S1536N1172
theorem r1006 : (∑ j : Row, |coeff 1006 j|) ≤ 8/10^11 :=
  close_row 1006 (p:=r1006Packed) (d:=r1006Den) (b:=4111) r1006Bits r1006Scale (by decide) r1006S0N2708
#print axioms r1006
end HopfSpec.MixedReport.FrozenRows.RowBatch
