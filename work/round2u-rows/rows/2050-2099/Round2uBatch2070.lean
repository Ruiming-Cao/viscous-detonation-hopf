import Round2uBatch2070P0
import Round2uBatch2070P1
import Round2uBatch2070P2
import Round2uBatch2070P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2070S0N1536 : Budget r2070Packed 2070 r2070Den 0 1536 96 := @join r2070Packed 2070 r2070Den 0 768 768 48 48 r2070Part0 r2070Part1
private theorem r2070S1536N1172 : Budget r2070Packed 2070 r2070Den 1536 1172 559 := @join r2070Packed 2070 r2070Den 1536 768 404 534 25 r2070Part2 r2070Part3
private theorem r2070S0N2708 : Budget r2070Packed 2070 r2070Den 0 2708 655 := @join r2070Packed 2070 r2070Den 0 1536 1172 96 559 r2070S0N1536 r2070S1536N1172
theorem r2070 : (∑ j : Row, |coeff 2070 j|) ≤ 8/10^11 :=
  close_row 2070 (p:=r2070Packed) (d:=r2070Den) (b:=655) r2070Bits r2070Scale (by decide) r2070S0N2708
#print axioms r2070
end HopfSpec.MixedReport.FrozenRows.RowBatch
