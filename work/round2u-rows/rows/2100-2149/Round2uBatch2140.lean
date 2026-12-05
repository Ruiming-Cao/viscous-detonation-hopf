import Round2uBatch2140P0
import Round2uBatch2140P1
import Round2uBatch2140P2
import Round2uBatch2140P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2140S0N1536 : Budget r2140Packed 2140 r2140Den 0 1536 96 := @join r2140Packed 2140 r2140Den 0 768 768 48 48 r2140Part0 r2140Part1
private theorem r2140S1536N1172 : Budget r2140Packed 2140 r2140Den 1536 1172 120 := @join r2140Packed 2140 r2140Den 1536 768 404 95 25 r2140Part2 r2140Part3
private theorem r2140S0N2708 : Budget r2140Packed 2140 r2140Den 0 2708 216 := @join r2140Packed 2140 r2140Den 0 1536 1172 96 120 r2140S0N1536 r2140S1536N1172
theorem r2140 : (∑ j : Row, |coeff 2140 j|) ≤ 8/10^11 :=
  close_row 2140 (p:=r2140Packed) (d:=r2140Den) (b:=216) r2140Bits r2140Scale (by decide) r2140S0N2708
#print axioms r2140
end HopfSpec.MixedReport.FrozenRows.RowBatch
