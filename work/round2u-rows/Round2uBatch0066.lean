import Round2uBatch0066P0
import Round2uBatch0066P1
import Round2uBatch0066P2
import Round2uBatch0066P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0066S0N1536 : Budget r0066Packed 66 r0066Den 0 1536 4375 := @join r0066Packed 66 r0066Den 0 768 768 2146 2229 r0066Part0 r0066Part1
private theorem r0066S1536N1172 : Budget r0066Packed 66 r0066Den 1536 1172 2162 := @join r0066Packed 66 r0066Den 1536 768 404 2137 25 r0066Part2 r0066Part3
private theorem r0066S0N2708 : Budget r0066Packed 66 r0066Den 0 2708 6537 := @join r0066Packed 66 r0066Den 0 1536 1172 4375 2162 r0066S0N1536 r0066S1536N1172
theorem r0066 : (∑ j : Row, |coeff 66 j|) ≤ 8/10^11 :=
  close_row 66 (p:=r0066Packed) (d:=r0066Den) (b:=6537) r0066Bits r0066Scale (by decide) r0066S0N2708
#print axioms r0066
end HopfSpec.MixedReport.FrozenRows.RowBatch
