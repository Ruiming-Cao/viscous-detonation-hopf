import Round2uBatch0237P0
import Round2uBatch0237P1
import Round2uBatch0237P2
import Round2uBatch0237P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0237S0N1536 : Budget r0237Packed 237 r0237Den 0 1536 2233 := @join r0237Packed 237 r0237Den 0 768 768 902 1331 r0237Part0 r0237Part1
private theorem r0237S1536N1172 : Budget r0237Packed 237 r0237Den 1536 1172 1334 := @join r0237Packed 237 r0237Den 1536 768 404 1309 25 r0237Part2 r0237Part3
private theorem r0237S0N2708 : Budget r0237Packed 237 r0237Den 0 2708 3567 := @join r0237Packed 237 r0237Den 0 1536 1172 2233 1334 r0237S0N1536 r0237S1536N1172
theorem r0237 : (∑ j : Row, |coeff 237 j|) ≤ 8/10^11 :=
  close_row 237 (p:=r0237Packed) (d:=r0237Den) (b:=3567) r0237Bits r0237Scale (by decide) r0237S0N2708
#print axioms r0237
end HopfSpec.MixedReport.FrozenRows.RowBatch
