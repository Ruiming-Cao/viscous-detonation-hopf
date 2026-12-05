import Round2uBatch2646P0
import Round2uBatch2646P1
import Round2uBatch2646P2
import Round2uBatch2646P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2646S0N1536 : Budget r2646Packed 2646 r2646Den 0 1536 96 := @join r2646Packed 2646 r2646Den 0 768 768 48 48 r2646Part0 r2646Part1
private theorem r2646S1536N1172 : Budget r2646Packed 2646 r2646Den 1536 1172 3031 := @join r2646Packed 2646 r2646Den 1536 768 404 48 2983 r2646Part2 r2646Part3
private theorem r2646S0N2708 : Budget r2646Packed 2646 r2646Den 0 2708 3127 := @join r2646Packed 2646 r2646Den 0 1536 1172 96 3031 r2646S0N1536 r2646S1536N1172
theorem r2646 : (∑ j : Row, |coeff 2646 j|) ≤ 8/10^11 :=
  close_row 2646 (p:=r2646Packed) (d:=r2646Den) (b:=3127) r2646Bits r2646Scale (by decide) r2646S0N2708
#print axioms r2646
end HopfSpec.MixedReport.FrozenRows.RowBatch
