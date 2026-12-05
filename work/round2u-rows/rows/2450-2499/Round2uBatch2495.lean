import Round2uBatch2495P0
import Round2uBatch2495P1
import Round2uBatch2495P2
import Round2uBatch2495P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2495S0N1536 : Budget r2495Packed 2495 r2495Den 0 1536 96 := @join r2495Packed 2495 r2495Den 0 768 768 48 48 r2495Part0 r2495Part1
private theorem r2495S1536N1172 : Budget r2495Packed 2495 r2495Den 1536 1172 2041 := @join r2495Packed 2495 r2495Den 1536 768 404 48 1993 r2495Part2 r2495Part3
private theorem r2495S0N2708 : Budget r2495Packed 2495 r2495Den 0 2708 2137 := @join r2495Packed 2495 r2495Den 0 1536 1172 96 2041 r2495S0N1536 r2495S1536N1172
theorem r2495 : (∑ j : Row, |coeff 2495 j|) ≤ 8/10^11 :=
  close_row 2495 (p:=r2495Packed) (d:=r2495Den) (b:=2137) r2495Bits r2495Scale (by decide) r2495S0N2708
#print axioms r2495
end HopfSpec.MixedReport.FrozenRows.RowBatch
