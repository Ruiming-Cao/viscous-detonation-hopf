import Round2uBatch0288P0
import Round2uBatch0288P1
import Round2uBatch0288P2
import Round2uBatch0288P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0288S0N1536 : Budget r0288Packed 288 r0288Den 0 1536 916 := @join r0288Packed 288 r0288Den 0 768 768 366 550 r0288Part0 r0288Part1
private theorem r0288S1536N1172 : Budget r0288Packed 288 r0288Den 1536 1172 631 := @join r0288Packed 288 r0288Den 1536 768 404 606 25 r0288Part2 r0288Part3
private theorem r0288S0N2708 : Budget r0288Packed 288 r0288Den 0 2708 1547 := @join r0288Packed 288 r0288Den 0 1536 1172 916 631 r0288S0N1536 r0288S1536N1172
theorem r0288 : (∑ j : Row, |coeff 288 j|) ≤ 8/10^11 :=
  close_row 288 (p:=r0288Packed) (d:=r0288Den) (b:=1547) r0288Bits r0288Scale (by decide) r0288S0N2708
#print axioms r0288
end HopfSpec.MixedReport.FrozenRows.RowBatch
