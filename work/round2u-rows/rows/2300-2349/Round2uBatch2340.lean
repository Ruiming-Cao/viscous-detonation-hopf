import Round2uBatch2340P0
import Round2uBatch2340P1
import Round2uBatch2340P2
import Round2uBatch2340P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2340S0N1536 : Budget r2340Packed 2340 r2340Den 0 1536 96 := @join r2340Packed 2340 r2340Den 0 768 768 48 48 r2340Part0 r2340Part1
private theorem r2340S1536N1172 : Budget r2340Packed 2340 r2340Den 1536 1172 187 := @join r2340Packed 2340 r2340Den 1536 768 404 48 139 r2340Part2 r2340Part3
private theorem r2340S0N2708 : Budget r2340Packed 2340 r2340Den 0 2708 283 := @join r2340Packed 2340 r2340Den 0 1536 1172 96 187 r2340S0N1536 r2340S1536N1172
theorem r2340 : (∑ j : Row, |coeff 2340 j|) ≤ 8/10^11 :=
  close_row 2340 (p:=r2340Packed) (d:=r2340Den) (b:=283) r2340Bits r2340Scale (by decide) r2340S0N2708
#print axioms r2340
end HopfSpec.MixedReport.FrozenRows.RowBatch
