import Round2uBatch1282P0
import Round2uBatch1282P1
import Round2uBatch1282P2
import Round2uBatch1282P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1282S0N1536 : Budget r1282Packed 1282 r1282Den 0 1536 997 := @join r1282Packed 1282 r1282Den 0 768 768 48 949 r1282Part0 r1282Part1
private theorem r1282S1536N1172 : Budget r1282Packed 1282 r1282Den 1536 1172 2355 := @join r1282Packed 1282 r1282Den 1536 768 404 2330 25 r1282Part2 r1282Part3
private theorem r1282S0N2708 : Budget r1282Packed 1282 r1282Den 0 2708 3352 := @join r1282Packed 1282 r1282Den 0 1536 1172 997 2355 r1282S0N1536 r1282S1536N1172
theorem r1282 : (∑ j : Row, |coeff 1282 j|) ≤ 8/10^11 :=
  close_row 1282 (p:=r1282Packed) (d:=r1282Den) (b:=3352) r1282Bits r1282Scale (by decide) r1282S0N2708
#print axioms r1282
end HopfSpec.MixedReport.FrozenRows.RowBatch
