import Round2uBatch1646P0
import Round2uBatch1646P1
import Round2uBatch1646P2
import Round2uBatch1646P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1646S0N1536 : Budget r1646Packed 1646 r1646Den 0 1536 96 := @join r1646Packed 1646 r1646Den 0 768 768 48 48 r1646Part0 r1646Part1
private theorem r1646S1536N1172 : Budget r1646Packed 1646 r1646Den 1536 1172 2041 := @join r1646Packed 1646 r1646Den 1536 768 404 2014 27 r1646Part2 r1646Part3
private theorem r1646S0N2708 : Budget r1646Packed 1646 r1646Den 0 2708 2137 := @join r1646Packed 1646 r1646Den 0 1536 1172 96 2041 r1646S0N1536 r1646S1536N1172
theorem r1646 : (∑ j : Row, |coeff 1646 j|) ≤ 8/10^11 :=
  close_row 1646 (p:=r1646Packed) (d:=r1646Den) (b:=2137) r1646Bits r1646Scale (by decide) r1646S0N2708
#print axioms r1646
end HopfSpec.MixedReport.FrozenRows.RowBatch
