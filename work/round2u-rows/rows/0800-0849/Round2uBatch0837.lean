import Round2uBatch0837P0
import Round2uBatch0837P1
import Round2uBatch0837P2
import Round2uBatch0837P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0837S0N1536 : Budget r0837Packed 837 r0837Den 0 1536 1303 := @join r0837Packed 837 r0837Den 0 768 768 48 1255 r0837Part0 r0837Part1
private theorem r0837S1536N1172 : Budget r0837Packed 837 r0837Den 1536 1172 1359 := @join r0837Packed 837 r0837Den 1536 768 404 1334 25 r0837Part2 r0837Part3
private theorem r0837S0N2708 : Budget r0837Packed 837 r0837Den 0 2708 2662 := @join r0837Packed 837 r0837Den 0 1536 1172 1303 1359 r0837S0N1536 r0837S1536N1172
theorem r0837 : (∑ j : Row, |coeff 837 j|) ≤ 8/10^11 :=
  close_row 837 (p:=r0837Packed) (d:=r0837Den) (b:=2662) r0837Bits r0837Scale (by decide) r0837S0N2708
#print axioms r0837
end HopfSpec.MixedReport.FrozenRows.RowBatch
