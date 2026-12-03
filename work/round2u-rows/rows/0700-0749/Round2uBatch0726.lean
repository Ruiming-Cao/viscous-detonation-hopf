import Round2uBatch0726P0
import Round2uBatch0726P1
import Round2uBatch0726P2
import Round2uBatch0726P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0726S0N1536 : Budget r0726Packed 726 r0726Den 0 1536 2508 := @join r0726Packed 726 r0726Den 0 768 768 209 2299 r0726Part0 r0726Part1
private theorem r0726S1536N1172 : Budget r0726Packed 726 r0726Den 1536 1172 2200 := @join r0726Packed 726 r0726Den 1536 768 404 2175 25 r0726Part2 r0726Part3
private theorem r0726S0N2708 : Budget r0726Packed 726 r0726Den 0 2708 4708 := @join r0726Packed 726 r0726Den 0 1536 1172 2508 2200 r0726S0N1536 r0726S1536N1172
theorem r0726 : (∑ j : Row, |coeff 726 j|) ≤ 8/10^11 :=
  close_row 726 (p:=r0726Packed) (d:=r0726Den) (b:=4708) r0726Bits r0726Scale (by decide) r0726S0N2708
#print axioms r0726
end HopfSpec.MixedReport.FrozenRows.RowBatch
