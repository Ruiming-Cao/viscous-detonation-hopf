import Round2uBatch2151P0
import Round2uBatch2151P1
import Round2uBatch2151P2
import Round2uBatch2151P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2151S0N1536 : Budget r2151Packed 2151 r2151Den 0 1536 96 := @join r2151Packed 2151 r2151Den 0 768 768 48 48 r2151Part0 r2151Part1
private theorem r2151S1536N1172 : Budget r2151Packed 2151 r2151Den 1536 1172 148 := @join r2151Packed 2151 r2151Den 1536 768 404 123 25 r2151Part2 r2151Part3
private theorem r2151S0N2708 : Budget r2151Packed 2151 r2151Den 0 2708 244 := @join r2151Packed 2151 r2151Den 0 1536 1172 96 148 r2151S0N1536 r2151S1536N1172
theorem r2151 : (∑ j : Row, |coeff 2151 j|) ≤ 8/10^11 :=
  close_row 2151 (p:=r2151Packed) (d:=r2151Den) (b:=244) r2151Bits r2151Scale (by decide) r2151S0N2708
#print axioms r2151
end HopfSpec.MixedReport.FrozenRows.RowBatch
