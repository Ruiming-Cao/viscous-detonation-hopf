import Round2uBatch2047P0
import Round2uBatch2047P1
import Round2uBatch2047P2
import Round2uBatch2047P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2047S0N1536 : Budget r2047Packed 2047 r2047Den 0 1536 96 := @join r2047Packed 2047 r2047Den 0 768 768 48 48 r2047Part0 r2047Part1
private theorem r2047S1536N1172 : Budget r2047Packed 2047 r2047Den 1536 1172 278 := @join r2047Packed 2047 r2047Den 1536 768 404 253 25 r2047Part2 r2047Part3
private theorem r2047S0N2708 : Budget r2047Packed 2047 r2047Den 0 2708 374 := @join r2047Packed 2047 r2047Den 0 1536 1172 96 278 r2047S0N1536 r2047S1536N1172
theorem r2047 : (∑ j : Row, |coeff 2047 j|) ≤ 8/10^11 :=
  close_row 2047 (p:=r2047Packed) (d:=r2047Den) (b:=374) r2047Bits r2047Scale (by decide) r2047S0N2708
#print axioms r2047
end HopfSpec.MixedReport.FrozenRows.RowBatch
