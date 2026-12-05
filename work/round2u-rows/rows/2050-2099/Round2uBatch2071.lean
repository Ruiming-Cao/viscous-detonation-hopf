import Round2uBatch2071P0
import Round2uBatch2071P1
import Round2uBatch2071P2
import Round2uBatch2071P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2071S0N1536 : Budget r2071Packed 2071 r2071Den 0 1536 96 := @join r2071Packed 2071 r2071Den 0 768 768 48 48 r2071Part0 r2071Part1
private theorem r2071S1536N1172 : Budget r2071Packed 2071 r2071Den 1536 1172 224 := @join r2071Packed 2071 r2071Den 1536 768 404 199 25 r2071Part2 r2071Part3
private theorem r2071S0N2708 : Budget r2071Packed 2071 r2071Den 0 2708 320 := @join r2071Packed 2071 r2071Den 0 1536 1172 96 224 r2071S0N1536 r2071S1536N1172
theorem r2071 : (∑ j : Row, |coeff 2071 j|) ≤ 8/10^11 :=
  close_row 2071 (p:=r2071Packed) (d:=r2071Den) (b:=320) r2071Bits r2071Scale (by decide) r2071S0N2708
#print axioms r2071
end HopfSpec.MixedReport.FrozenRows.RowBatch
