import Round2uBatch0339P0
import Round2uBatch0339P1
import Round2uBatch0339P2
import Round2uBatch0339P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0339S0N1536 : Budget r0339Packed 339 r0339Den 0 1536 1212 := @join r0339Packed 339 r0339Den 0 768 768 475 737 r0339Part0 r0339Part1
private theorem r0339S1536N1172 : Budget r0339Packed 339 r0339Den 1536 1172 796 := @join r0339Packed 339 r0339Den 1536 768 404 771 25 r0339Part2 r0339Part3
private theorem r0339S0N2708 : Budget r0339Packed 339 r0339Den 0 2708 2008 := @join r0339Packed 339 r0339Den 0 1536 1172 1212 796 r0339S0N1536 r0339S1536N1172
theorem r0339 : (∑ j : Row, |coeff 339 j|) ≤ 8/10^11 :=
  close_row 339 (p:=r0339Packed) (d:=r0339Den) (b:=2008) r0339Bits r0339Scale (by decide) r0339S0N2708
#print axioms r0339
end HopfSpec.MixedReport.FrozenRows.RowBatch
