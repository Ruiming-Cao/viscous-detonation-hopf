import Round2uBatch0709P0
import Round2uBatch0709P1
import Round2uBatch0709P2
import Round2uBatch0709P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0709S0N1536 : Budget r0709Packed 709 r0709Den 0 1536 1423 := @join r0709Packed 709 r0709Den 0 768 768 169 1254 r0709Part0 r0709Part1
private theorem r0709S1536N1172 : Budget r0709Packed 709 r0709Den 1536 1172 1311 := @join r0709Packed 709 r0709Den 1536 768 404 1286 25 r0709Part2 r0709Part3
private theorem r0709S0N2708 : Budget r0709Packed 709 r0709Den 0 2708 2734 := @join r0709Packed 709 r0709Den 0 1536 1172 1423 1311 r0709S0N1536 r0709S1536N1172
theorem r0709 : (∑ j : Row, |coeff 709 j|) ≤ 8/10^11 :=
  close_row 709 (p:=r0709Packed) (d:=r0709Den) (b:=2734) r0709Bits r0709Scale (by decide) r0709S0N2708
#print axioms r0709
end HopfSpec.MixedReport.FrozenRows.RowBatch
