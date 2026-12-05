import Round2uBatch0766P0
import Round2uBatch0766P1
import Round2uBatch0766P2
import Round2uBatch0766P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0766S0N1536 : Budget r0766Packed 766 r0766Den 0 1536 2452 := @join r0766Packed 766 r0766Den 0 768 768 102 2350 r0766Part0 r0766Part1
private theorem r0766S1536N1172 : Budget r0766Packed 766 r0766Den 1536 1172 2287 := @join r0766Packed 766 r0766Den 1536 768 404 2262 25 r0766Part2 r0766Part3
private theorem r0766S0N2708 : Budget r0766Packed 766 r0766Den 0 2708 4739 := @join r0766Packed 766 r0766Den 0 1536 1172 2452 2287 r0766S0N1536 r0766S1536N1172
theorem r0766 : (∑ j : Row, |coeff 766 j|) ≤ 8/10^11 :=
  close_row 766 (p:=r0766Packed) (d:=r0766Den) (b:=4739) r0766Bits r0766Scale (by decide) r0766S0N2708
#print axioms r0766
end HopfSpec.MixedReport.FrozenRows.RowBatch
