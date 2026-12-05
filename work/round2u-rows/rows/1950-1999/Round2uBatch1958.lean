import Round2uBatch1958P0
import Round2uBatch1958P1
import Round2uBatch1958P2
import Round2uBatch1958P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1958S0N1536 : Budget r1958Packed 1958 r1958Den 0 1536 96 := @join r1958Packed 1958 r1958Den 0 768 768 48 48 r1958Part0 r1958Part1
private theorem r1958S1536N1172 : Budget r1958Packed 1958 r1958Den 1536 1172 851 := @join r1958Packed 1958 r1958Den 1536 768 404 826 25 r1958Part2 r1958Part3
private theorem r1958S0N2708 : Budget r1958Packed 1958 r1958Den 0 2708 947 := @join r1958Packed 1958 r1958Den 0 1536 1172 96 851 r1958S0N1536 r1958S1536N1172
theorem r1958 : (∑ j : Row, |coeff 1958 j|) ≤ 8/10^11 :=
  close_row 1958 (p:=r1958Packed) (d:=r1958Den) (b:=947) r1958Bits r1958Scale (by decide) r1958S0N2708
#print axioms r1958
end HopfSpec.MixedReport.FrozenRows.RowBatch
