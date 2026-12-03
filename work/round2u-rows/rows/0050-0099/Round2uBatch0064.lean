import Round2uBatch0064P0
import Round2uBatch0064P1
import Round2uBatch0064P2
import Round2uBatch0064P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0064S0N1536 : Budget r0064Packed 64 r0064Den 0 1536 1094 := @join r0064Packed 64 r0064Den 0 768 768 504 590 r0064Part0 r0064Part1
private theorem r0064S1536N1172 : Budget r0064Packed 64 r0064Den 1536 1172 618 := @join r0064Packed 64 r0064Den 1536 768 404 593 25 r0064Part2 r0064Part3
private theorem r0064S0N2708 : Budget r0064Packed 64 r0064Den 0 2708 1712 := @join r0064Packed 64 r0064Den 0 1536 1172 1094 618 r0064S0N1536 r0064S1536N1172
theorem r0064 : (∑ j : Row, |coeff 64 j|) ≤ 8/10^11 :=
  close_row 64 (p:=r0064Packed) (d:=r0064Den) (b:=1712) r0064Bits r0064Scale (by decide) r0064S0N2708
#print axioms r0064
end HopfSpec.MixedReport.FrozenRows.RowBatch
