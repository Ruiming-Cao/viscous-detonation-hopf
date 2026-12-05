import Round2uBatch2209P0
import Round2uBatch2209P1
import Round2uBatch2209P2
import Round2uBatch2209P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2209S0N1536 : Budget r2209Packed 2209 r2209Den 0 1536 96 := @join r2209Packed 2209 r2209Den 0 768 768 48 48 r2209Part0 r2209Part1
private theorem r2209S1536N1172 : Budget r2209Packed 2209 r2209Den 1536 1172 161 := @join r2209Packed 2209 r2209Den 1536 768 404 131 30 r2209Part2 r2209Part3
private theorem r2209S0N2708 : Budget r2209Packed 2209 r2209Den 0 2708 257 := @join r2209Packed 2209 r2209Den 0 1536 1172 96 161 r2209S0N1536 r2209S1536N1172
theorem r2209 : (∑ j : Row, |coeff 2209 j|) ≤ 8/10^11 :=
  close_row 2209 (p:=r2209Packed) (d:=r2209Den) (b:=257) r2209Bits r2209Scale (by decide) r2209S0N2708
#print axioms r2209
end HopfSpec.MixedReport.FrozenRows.RowBatch
