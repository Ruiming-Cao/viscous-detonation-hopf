import Round2uBatch2693P0
import Round2uBatch2693P1
import Round2uBatch2693P2
import Round2uBatch2693P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2693S0N1536 : Budget r2693Packed 2693 r2693Den 0 1536 96 := @join r2693Packed 2693 r2693Den 0 768 768 48 48 r2693Part0 r2693Part1
private theorem r2693S1536N1172 : Budget r2693Packed 2693 r2693Den 1536 1172 1279 := @join r2693Packed 2693 r2693Den 1536 768 404 48 1231 r2693Part2 r2693Part3
private theorem r2693S0N2708 : Budget r2693Packed 2693 r2693Den 0 2708 1375 := @join r2693Packed 2693 r2693Den 0 1536 1172 96 1279 r2693S0N1536 r2693S1536N1172
theorem r2693 : (∑ j : Row, |coeff 2693 j|) ≤ 8/10^11 :=
  close_row 2693 (p:=r2693Packed) (d:=r2693Den) (b:=1375) r2693Bits r2693Scale (by decide) r2693S0N2708
#print axioms r2693
end HopfSpec.MixedReport.FrozenRows.RowBatch
