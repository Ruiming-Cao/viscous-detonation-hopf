import Round2uBatch1066P0
import Round2uBatch1066P1
import Round2uBatch1066P2
import Round2uBatch1066P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1066S0N1536 : Budget r1066Packed 1066 r1066Den 0 1536 1543 := @join r1066Packed 1066 r1066Den 0 768 768 48 1495 r1066Part0 r1066Part1
private theorem r1066S1536N1172 : Budget r1066Packed 1066 r1066Den 1536 1172 2327 := @join r1066Packed 1066 r1066Den 1536 768 404 2301 26 r1066Part2 r1066Part3
private theorem r1066S0N2708 : Budget r1066Packed 1066 r1066Den 0 2708 3870 := @join r1066Packed 1066 r1066Den 0 1536 1172 1543 2327 r1066S0N1536 r1066S1536N1172
theorem r1066 : (∑ j : Row, |coeff 1066 j|) ≤ 8/10^11 :=
  close_row 1066 (p:=r1066Packed) (d:=r1066Den) (b:=3870) r1066Bits r1066Scale (by decide) r1066S0N2708
#print axioms r1066
end HopfSpec.MixedReport.FrozenRows.RowBatch
