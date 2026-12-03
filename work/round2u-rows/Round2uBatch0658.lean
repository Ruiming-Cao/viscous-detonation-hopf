import Round2uBatch0658P0
import Round2uBatch0658P1
import Round2uBatch0658P2
import Round2uBatch0658P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0658S0N1536 : Budget r0658Packed 658 r0658Den 0 1536 2776 := @join r0658Packed 658 r0658Den 0 768 768 383 2393 r0658Part0 r0658Part1
private theorem r0658S1536N1172 : Budget r0658Packed 658 r0658Den 1536 1172 2252 := @join r0658Packed 658 r0658Den 1536 768 404 2227 25 r0658Part2 r0658Part3
private theorem r0658S0N2708 : Budget r0658Packed 658 r0658Den 0 2708 5028 := @join r0658Packed 658 r0658Den 0 1536 1172 2776 2252 r0658S0N1536 r0658S1536N1172
theorem r0658 : (∑ j : Row, |coeff 658 j|) ≤ 8/10^11 :=
  close_row 658 (p:=r0658Packed) (d:=r0658Den) (b:=5028) r0658Bits r0658Scale (by decide) r0658S0N2708
#print axioms r0658
end HopfSpec.MixedReport.FrozenRows.RowBatch
