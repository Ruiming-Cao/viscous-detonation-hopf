import Round2uBatch2006P0
import Round2uBatch2006P1
import Round2uBatch2006P2
import Round2uBatch2006P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2006S0N1536 : Budget r2006Packed 2006 r2006Den 0 1536 96 := @join r2006Packed 2006 r2006Den 0 768 768 48 48 r2006Part0 r2006Part1
private theorem r2006S1536N1172 : Budget r2006Packed 2006 r2006Den 1536 1172 768 := @join r2006Packed 2006 r2006Den 1536 768 404 742 26 r2006Part2 r2006Part3
private theorem r2006S0N2708 : Budget r2006Packed 2006 r2006Den 0 2708 864 := @join r2006Packed 2006 r2006Den 0 1536 1172 96 768 r2006S0N1536 r2006S1536N1172
theorem r2006 : (∑ j : Row, |coeff 2006 j|) ≤ 8/10^11 :=
  close_row 2006 (p:=r2006Packed) (d:=r2006Den) (b:=864) r2006Bits r2006Scale (by decide) r2006S0N2708
#print axioms r2006
end HopfSpec.MixedReport.FrozenRows.RowBatch
