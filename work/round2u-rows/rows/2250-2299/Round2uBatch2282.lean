import Round2uBatch2282P0
import Round2uBatch2282P1
import Round2uBatch2282P2
import Round2uBatch2282P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2282S0N1536 : Budget r2282Packed 2282 r2282Den 0 1536 96 := @join r2282Packed 2282 r2282Den 0 768 768 48 48 r2282Part0 r2282Part1
private theorem r2282S1536N1172 : Budget r2282Packed 2282 r2282Den 1536 1172 288 := @join r2282Packed 2282 r2282Den 1536 768 404 107 181 r2282Part2 r2282Part3
private theorem r2282S0N2708 : Budget r2282Packed 2282 r2282Den 0 2708 384 := @join r2282Packed 2282 r2282Den 0 1536 1172 96 288 r2282S0N1536 r2282S1536N1172
theorem r2282 : (∑ j : Row, |coeff 2282 j|) ≤ 8/10^11 :=
  close_row 2282 (p:=r2282Packed) (d:=r2282Den) (b:=384) r2282Bits r2282Scale (by decide) r2282S0N2708
#print axioms r2282
end HopfSpec.MixedReport.FrozenRows.RowBatch
