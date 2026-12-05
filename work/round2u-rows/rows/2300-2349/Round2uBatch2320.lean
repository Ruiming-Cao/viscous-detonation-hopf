import Round2uBatch2320P0
import Round2uBatch2320P1
import Round2uBatch2320P2
import Round2uBatch2320P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2320S0N1536 : Budget r2320Packed 2320 r2320Den 0 1536 96 := @join r2320Packed 2320 r2320Den 0 768 768 48 48 r2320Part0 r2320Part1
private theorem r2320S1536N1172 : Budget r2320Packed 2320 r2320Den 1536 1172 156 := @join r2320Packed 2320 r2320Den 1536 768 404 48 108 r2320Part2 r2320Part3
private theorem r2320S0N2708 : Budget r2320Packed 2320 r2320Den 0 2708 252 := @join r2320Packed 2320 r2320Den 0 1536 1172 96 156 r2320S0N1536 r2320S1536N1172
theorem r2320 : (∑ j : Row, |coeff 2320 j|) ≤ 8/10^11 :=
  close_row 2320 (p:=r2320Packed) (d:=r2320Den) (b:=252) r2320Bits r2320Scale (by decide) r2320S0N2708
#print axioms r2320
end HopfSpec.MixedReport.FrozenRows.RowBatch
