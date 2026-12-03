import Round2uBatch0259P0
import Round2uBatch0259P1
import Round2uBatch0259P2
import Round2uBatch0259P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0259S0N1536 : Budget r0259Packed 259 r0259Den 0 1536 1295 := @join r0259Packed 259 r0259Den 0 768 768 548 747 r0259Part0 r0259Part1
private theorem r0259S1536N1172 : Budget r0259Packed 259 r0259Den 1536 1172 798 := @join r0259Packed 259 r0259Den 1536 768 404 773 25 r0259Part2 r0259Part3
private theorem r0259S0N2708 : Budget r0259Packed 259 r0259Den 0 2708 2093 := @join r0259Packed 259 r0259Den 0 1536 1172 1295 798 r0259S0N1536 r0259S1536N1172
theorem r0259 : (∑ j : Row, |coeff 259 j|) ≤ 8/10^11 :=
  close_row 259 (p:=r0259Packed) (d:=r0259Den) (b:=2093) r0259Bits r0259Scale (by decide) r0259S0N2708
#print axioms r0259
end HopfSpec.MixedReport.FrozenRows.RowBatch
