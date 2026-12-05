import Round2uBatch2548P0
import Round2uBatch2548P1
import Round2uBatch2548P2
import Round2uBatch2548P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2548S0N1536 : Budget r2548Packed 2548 r2548Den 0 1536 96 := @join r2548Packed 2548 r2548Den 0 768 768 48 48 r2548Part0 r2548Part1
private theorem r2548S1536N1172 : Budget r2548Packed 2548 r2548Den 1536 1172 900 := @join r2548Packed 2548 r2548Den 1536 768 404 48 852 r2548Part2 r2548Part3
private theorem r2548S0N2708 : Budget r2548Packed 2548 r2548Den 0 2708 996 := @join r2548Packed 2548 r2548Den 0 1536 1172 96 900 r2548S0N1536 r2548S1536N1172
theorem r2548 : (∑ j : Row, |coeff 2548 j|) ≤ 8/10^11 :=
  close_row 2548 (p:=r2548Packed) (d:=r2548Den) (b:=996) r2548Bits r2548Scale (by decide) r2548S0N2708
#print axioms r2548
end HopfSpec.MixedReport.FrozenRows.RowBatch
