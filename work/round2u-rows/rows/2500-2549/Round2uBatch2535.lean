import Round2uBatch2535P0
import Round2uBatch2535P1
import Round2uBatch2535P2
import Round2uBatch2535P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2535S0N1536 : Budget r2535Packed 2535 r2535Den 0 1536 96 := @join r2535Packed 2535 r2535Den 0 768 768 48 48 r2535Part0 r2535Part1
private theorem r2535S1536N1172 : Budget r2535Packed 2535 r2535Den 1536 1172 973 := @join r2535Packed 2535 r2535Den 1536 768 404 48 925 r2535Part2 r2535Part3
private theorem r2535S0N2708 : Budget r2535Packed 2535 r2535Den 0 2708 1069 := @join r2535Packed 2535 r2535Den 0 1536 1172 96 973 r2535S0N1536 r2535S1536N1172
theorem r2535 : (∑ j : Row, |coeff 2535 j|) ≤ 8/10^11 :=
  close_row 2535 (p:=r2535Packed) (d:=r2535Den) (b:=1069) r2535Bits r2535Scale (by decide) r2535S0N2708
#print axioms r2535
end HopfSpec.MixedReport.FrozenRows.RowBatch
