import Round2uBatch0280P0
import Round2uBatch0280P1
import Round2uBatch0280P2
import Round2uBatch0280P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0280S0N1536 : Budget r0280Packed 280 r0280Den 0 1536 945 := @join r0280Packed 280 r0280Den 0 768 768 373 572 r0280Part0 r0280Part1
private theorem r0280S1536N1172 : Budget r0280Packed 280 r0280Den 1536 1172 596 := @join r0280Packed 280 r0280Den 1536 768 404 571 25 r0280Part2 r0280Part3
private theorem r0280S0N2708 : Budget r0280Packed 280 r0280Den 0 2708 1541 := @join r0280Packed 280 r0280Den 0 1536 1172 945 596 r0280S0N1536 r0280S1536N1172
theorem r0280 : (∑ j : Row, |coeff 280 j|) ≤ 8/10^11 :=
  close_row 280 (p:=r0280Packed) (d:=r0280Den) (b:=1541) r0280Bits r0280Scale (by decide) r0280S0N2708
#print axioms r0280
end HopfSpec.MixedReport.FrozenRows.RowBatch
