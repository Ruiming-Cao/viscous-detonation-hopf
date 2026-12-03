import Round2uBatch0152P0
import Round2uBatch0152P1
import Round2uBatch0152P2
import Round2uBatch0152P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0152S0N1536 : Budget r0152Packed 152 r0152Den 0 1536 1023 := @join r0152Packed 152 r0152Den 0 768 768 441 582 r0152Part0 r0152Part1
private theorem r0152S1536N1172 : Budget r0152Packed 152 r0152Den 1536 1172 578 := @join r0152Packed 152 r0152Den 1536 768 404 553 25 r0152Part2 r0152Part3
private theorem r0152S0N2708 : Budget r0152Packed 152 r0152Den 0 2708 1601 := @join r0152Packed 152 r0152Den 0 1536 1172 1023 578 r0152S0N1536 r0152S1536N1172
theorem r0152 : (∑ j : Row, |coeff 152 j|) ≤ 8/10^11 :=
  close_row 152 (p:=r0152Packed) (d:=r0152Den) (b:=1601) r0152Bits r0152Scale (by decide) r0152S0N2708
#print axioms r0152
end HopfSpec.MixedReport.FrozenRows.RowBatch
