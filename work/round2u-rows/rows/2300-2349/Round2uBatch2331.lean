import Round2uBatch2331P0
import Round2uBatch2331P1
import Round2uBatch2331P2
import Round2uBatch2331P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2331S0N1536 : Budget r2331Packed 2331 r2331Den 0 1536 96 := @join r2331Packed 2331 r2331Den 0 768 768 48 48 r2331Part0 r2331Part1
private theorem r2331S1536N1172 : Budget r2331Packed 2331 r2331Den 1536 1172 236 := @join r2331Packed 2331 r2331Den 1536 768 404 50 186 r2331Part2 r2331Part3
private theorem r2331S0N2708 : Budget r2331Packed 2331 r2331Den 0 2708 332 := @join r2331Packed 2331 r2331Den 0 1536 1172 96 236 r2331S0N1536 r2331S1536N1172
theorem r2331 : (∑ j : Row, |coeff 2331 j|) ≤ 8/10^11 :=
  close_row 2331 (p:=r2331Packed) (d:=r2331Den) (b:=332) r2331Bits r2331Scale (by decide) r2331S0N2708
#print axioms r2331
end HopfSpec.MixedReport.FrozenRows.RowBatch
