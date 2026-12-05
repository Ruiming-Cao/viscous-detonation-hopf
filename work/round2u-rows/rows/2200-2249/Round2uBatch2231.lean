import Round2uBatch2231P0
import Round2uBatch2231P1
import Round2uBatch2231P2
import Round2uBatch2231P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2231S0N1536 : Budget r2231Packed 2231 r2231Den 0 1536 96 := @join r2231Packed 2231 r2231Den 0 768 768 48 48 r2231Part0 r2231Part1
private theorem r2231S1536N1172 : Budget r2231Packed 2231 r2231Den 1536 1172 170 := @join r2231Packed 2231 r2231Den 1536 768 404 141 29 r2231Part2 r2231Part3
private theorem r2231S0N2708 : Budget r2231Packed 2231 r2231Den 0 2708 266 := @join r2231Packed 2231 r2231Den 0 1536 1172 96 170 r2231S0N1536 r2231S1536N1172
theorem r2231 : (∑ j : Row, |coeff 2231 j|) ≤ 8/10^11 :=
  close_row 2231 (p:=r2231Packed) (d:=r2231Den) (b:=266) r2231Bits r2231Scale (by decide) r2231S0N2708
#print axioms r2231
end HopfSpec.MixedReport.FrozenRows.RowBatch
