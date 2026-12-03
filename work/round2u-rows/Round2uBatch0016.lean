import Round2uBatch0016P0
import Round2uBatch0016P1
import Round2uBatch0016P2
import Round2uBatch0016P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0016S0N1536 : Budget r0016Packed 16 r0016Den 0 1536 1124 := @join r0016Packed 16 r0016Den 0 768 768 529 595 r0016Part0 r0016Part1
private theorem r0016S1536N1172 : Budget r0016Packed 16 r0016Den 1536 1172 631 := @join r0016Packed 16 r0016Den 1536 768 404 606 25 r0016Part2 r0016Part3
private theorem r0016S0N2708 : Budget r0016Packed 16 r0016Den 0 2708 1755 := @join r0016Packed 16 r0016Den 0 1536 1172 1124 631 r0016S0N1536 r0016S1536N1172
theorem r0016 : (∑ j : Row, |coeff 16 j|) ≤ 8/10^11 :=
  close_row 16 (p:=r0016Packed) (d:=r0016Den) (b:=1755) r0016Bits r0016Scale (by decide) r0016S0N2708
#print axioms r0016
end HopfSpec.MixedReport.FrozenRows.RowBatch
