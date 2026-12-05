import Round2uBatch2234P0
import Round2uBatch2234P1
import Round2uBatch2234P2
import Round2uBatch2234P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2234S0N1536 : Budget r2234Packed 2234 r2234Den 0 1536 96 := @join r2234Packed 2234 r2234Den 0 768 768 48 48 r2234Part0 r2234Part1
private theorem r2234S1536N1172 : Budget r2234Packed 2234 r2234Den 1536 1172 291 := @join r2234Packed 2234 r2234Den 1536 768 404 237 54 r2234Part2 r2234Part3
private theorem r2234S0N2708 : Budget r2234Packed 2234 r2234Den 0 2708 387 := @join r2234Packed 2234 r2234Den 0 1536 1172 96 291 r2234S0N1536 r2234S1536N1172
theorem r2234 : (∑ j : Row, |coeff 2234 j|) ≤ 8/10^11 :=
  close_row 2234 (p:=r2234Packed) (d:=r2234Den) (b:=387) r2234Bits r2234Scale (by decide) r2234S0N2708
#print axioms r2234
end HopfSpec.MixedReport.FrozenRows.RowBatch
