import Round2uBatch0200P0
import Round2uBatch0200P1
import Round2uBatch0200P2
import Round2uBatch0200P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0200S0N1536 : Budget r0200Packed 200 r0200Den 0 1536 1007 := @join r0200Packed 200 r0200Den 0 768 768 415 592 r0200Part0 r0200Part1
private theorem r0200S1536N1172 : Budget r0200Packed 200 r0200Den 1536 1172 636 := @join r0200Packed 200 r0200Den 1536 768 404 611 25 r0200Part2 r0200Part3
private theorem r0200S0N2708 : Budget r0200Packed 200 r0200Den 0 2708 1643 := @join r0200Packed 200 r0200Den 0 1536 1172 1007 636 r0200S0N1536 r0200S1536N1172
theorem r0200 : (∑ j : Row, |coeff 200 j|) ≤ 8/10^11 :=
  close_row 200 (p:=r0200Packed) (d:=r0200Den) (b:=1643) r0200Bits r0200Scale (by decide) r0200S0N2708
#print axioms r0200
end HopfSpec.MixedReport.FrozenRows.RowBatch
