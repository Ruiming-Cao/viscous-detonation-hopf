import Round2uBatch1761P0
import Round2uBatch1761P1
import Round2uBatch1761P2
import Round2uBatch1761P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1761S0N1536 : Budget r1761Packed 1761 r1761Den 0 1536 96 := @join r1761Packed 1761 r1761Den 0 768 768 48 48 r1761Part0 r1761Part1
private theorem r1761S1536N1172 : Budget r1761Packed 1761 r1761Den 1536 1172 851 := @join r1761Packed 1761 r1761Den 1536 768 404 826 25 r1761Part2 r1761Part3
private theorem r1761S0N2708 : Budget r1761Packed 1761 r1761Den 0 2708 947 := @join r1761Packed 1761 r1761Den 0 1536 1172 96 851 r1761S0N1536 r1761S1536N1172
theorem r1761 : (∑ j : Row, |coeff 1761 j|) ≤ 8/10^11 :=
  close_row 1761 (p:=r1761Packed) (d:=r1761Den) (b:=947) r1761Bits r1761Scale (by decide) r1761S0N2708
#print axioms r1761
end HopfSpec.MixedReport.FrozenRows.RowBatch
