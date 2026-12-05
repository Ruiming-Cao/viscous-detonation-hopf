import Round2uBatch1063P0
import Round2uBatch1063P1
import Round2uBatch1063P2
import Round2uBatch1063P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1063S0N1536 : Budget r1063Packed 1063 r1063Den 0 1536 593 := @join r1063Packed 1063 r1063Den 0 768 768 48 545 r1063Part0 r1063Part1
private theorem r1063S1536N1172 : Budget r1063Packed 1063 r1063Den 1536 1172 838 := @join r1063Packed 1063 r1063Den 1536 768 404 813 25 r1063Part2 r1063Part3
private theorem r1063S0N2708 : Budget r1063Packed 1063 r1063Den 0 2708 1431 := @join r1063Packed 1063 r1063Den 0 1536 1172 593 838 r1063S0N1536 r1063S1536N1172
theorem r1063 : (∑ j : Row, |coeff 1063 j|) ≤ 8/10^11 :=
  close_row 1063 (p:=r1063Packed) (d:=r1063Den) (b:=1431) r1063Bits r1063Scale (by decide) r1063S0N2708
#print axioms r1063
end HopfSpec.MixedReport.FrozenRows.RowBatch
