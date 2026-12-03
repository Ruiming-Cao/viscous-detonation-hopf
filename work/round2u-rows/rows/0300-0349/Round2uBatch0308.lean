import Round2uBatch0308P0
import Round2uBatch0308P1
import Round2uBatch0308P2
import Round2uBatch0308P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0308S0N1536 : Budget r0308Packed 308 r0308Den 0 1536 889 := @join r0308Packed 308 r0308Den 0 768 768 352 537 r0308Part0 r0308Part1
private theorem r0308S1536N1172 : Budget r0308Packed 308 r0308Den 1536 1172 620 := @join r0308Packed 308 r0308Den 1536 768 404 595 25 r0308Part2 r0308Part3
private theorem r0308S0N2708 : Budget r0308Packed 308 r0308Den 0 2708 1509 := @join r0308Packed 308 r0308Den 0 1536 1172 889 620 r0308S0N1536 r0308S1536N1172
theorem r0308 : (∑ j : Row, |coeff 308 j|) ≤ 8/10^11 :=
  close_row 308 (p:=r0308Packed) (d:=r0308Den) (b:=1509) r0308Bits r0308Scale (by decide) r0308S0N2708
#print axioms r0308
end HopfSpec.MixedReport.FrozenRows.RowBatch
