import Round2uBatch0372P0
import Round2uBatch0372P1
import Round2uBatch0372P2
import Round2uBatch0372P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0372S0N1536 : Budget r0372Packed 372 r0372Den 0 1536 863 := @join r0372Packed 372 r0372Den 0 768 768 310 553 r0372Part0 r0372Part1
private theorem r0372S1536N1172 : Budget r0372Packed 372 r0372Den 1536 1172 575 := @join r0372Packed 372 r0372Den 1536 768 404 550 25 r0372Part2 r0372Part3
private theorem r0372S0N2708 : Budget r0372Packed 372 r0372Den 0 2708 1438 := @join r0372Packed 372 r0372Den 0 1536 1172 863 575 r0372S0N1536 r0372S1536N1172
theorem r0372 : (∑ j : Row, |coeff 372 j|) ≤ 8/10^11 :=
  close_row 372 (p:=r0372Packed) (d:=r0372Den) (b:=1438) r0372Bits r0372Scale (by decide) r0372S0N2708
#print axioms r0372
end HopfSpec.MixedReport.FrozenRows.RowBatch
