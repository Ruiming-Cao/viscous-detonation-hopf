import Round2uBatch1519P0
import Round2uBatch1519P1
import Round2uBatch1519P2
import Round2uBatch1519P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1519S0N1536 : Budget r1519Packed 1519 r1519Den 0 1536 144 := @join r1519Packed 1519 r1519Den 0 768 768 48 96 r1519Part0 r1519Part1
private theorem r1519S1536N1172 : Budget r1519Packed 1519 r1519Den 1536 1172 775 := @join r1519Packed 1519 r1519Den 1536 768 404 750 25 r1519Part2 r1519Part3
private theorem r1519S0N2708 : Budget r1519Packed 1519 r1519Den 0 2708 919 := @join r1519Packed 1519 r1519Den 0 1536 1172 144 775 r1519S0N1536 r1519S1536N1172
theorem r1519 : (∑ j : Row, |coeff 1519 j|) ≤ 8/10^11 :=
  close_row 1519 (p:=r1519Packed) (d:=r1519Den) (b:=919) r1519Bits r1519Scale (by decide) r1519S0N2708
#print axioms r1519
end HopfSpec.MixedReport.FrozenRows.RowBatch
