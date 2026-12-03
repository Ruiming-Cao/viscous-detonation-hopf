import Round2uBatch0553P0
import Round2uBatch0553P1
import Round2uBatch0553P2
import Round2uBatch0553P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0553S0N1536 : Budget r0553Packed 553 r0553Den 0 1536 1763 := @join r0553Packed 553 r0553Den 0 768 768 420 1343 r0553Part0 r0553Part1
private theorem r0553S1536N1172 : Budget r0553Packed 553 r0553Den 1536 1172 1375 := @join r0553Packed 553 r0553Den 1536 768 404 1350 25 r0553Part2 r0553Part3
private theorem r0553S0N2708 : Budget r0553Packed 553 r0553Den 0 2708 3138 := @join r0553Packed 553 r0553Den 0 1536 1172 1763 1375 r0553S0N1536 r0553S1536N1172
theorem r0553 : (∑ j : Row, |coeff 553 j|) ≤ 8/10^11 :=
  close_row 553 (p:=r0553Packed) (d:=r0553Den) (b:=3138) r0553Bits r0553Scale (by decide) r0553S0N2708
#print axioms r0553
end HopfSpec.MixedReport.FrozenRows.RowBatch
