import Round2uBatch2519P0
import Round2uBatch2519P1
import Round2uBatch2519P2
import Round2uBatch2519P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2519S0N1536 : Budget r2519Packed 2519 r2519Den 0 1536 96 := @join r2519Packed 2519 r2519Den 0 768 768 48 48 r2519Part0 r2519Part1
private theorem r2519S1536N1172 : Budget r2519Packed 2519 r2519Den 1536 1172 1469 := @join r2519Packed 2519 r2519Den 1536 768 404 48 1421 r2519Part2 r2519Part3
private theorem r2519S0N2708 : Budget r2519Packed 2519 r2519Den 0 2708 1565 := @join r2519Packed 2519 r2519Den 0 1536 1172 96 1469 r2519S0N1536 r2519S1536N1172
theorem r2519 : (∑ j : Row, |coeff 2519 j|) ≤ 8/10^11 :=
  close_row 2519 (p:=r2519Packed) (d:=r2519Den) (b:=1565) r2519Bits r2519Scale (by decide) r2519S0N2708
#print axioms r2519
end HopfSpec.MixedReport.FrozenRows.RowBatch
