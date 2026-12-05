import Round2uBatch0817P0
import Round2uBatch0817P1
import Round2uBatch0817P2
import Round2uBatch0817P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0817S0N1536 : Budget r0817Packed 817 r0817Den 0 1536 1353 := @join r0817Packed 817 r0817Den 0 768 768 48 1305 r0817Part0 r0817Part1
private theorem r0817S1536N1172 : Budget r0817Packed 817 r0817Den 1536 1172 1408 := @join r0817Packed 817 r0817Den 1536 768 404 1383 25 r0817Part2 r0817Part3
private theorem r0817S0N2708 : Budget r0817Packed 817 r0817Den 0 2708 2761 := @join r0817Packed 817 r0817Den 0 1536 1172 1353 1408 r0817S0N1536 r0817S1536N1172
theorem r0817 : (∑ j : Row, |coeff 817 j|) ≤ 8/10^11 :=
  close_row 817 (p:=r0817Packed) (d:=r0817Den) (b:=2761) r0817Bits r0817Scale (by decide) r0817S0N2708
#print axioms r0817
end HopfSpec.MixedReport.FrozenRows.RowBatch
