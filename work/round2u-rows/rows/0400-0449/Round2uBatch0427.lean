import Round2uBatch0427P0
import Round2uBatch0427P1
import Round2uBatch0427P2
import Round2uBatch0427P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0427S0N1536 : Budget r0427Packed 427 r0427Den 0 1536 1156 := @join r0427Packed 427 r0427Den 0 768 768 395 761 r0427Part0 r0427Part1
private theorem r0427S1536N1172 : Budget r0427Packed 427 r0427Den 1536 1172 772 := @join r0427Packed 427 r0427Den 1536 768 404 747 25 r0427Part2 r0427Part3
private theorem r0427S0N2708 : Budget r0427Packed 427 r0427Den 0 2708 1928 := @join r0427Packed 427 r0427Den 0 1536 1172 1156 772 r0427S0N1536 r0427S1536N1172
theorem r0427 : (∑ j : Row, |coeff 427 j|) ≤ 8/10^11 :=
  close_row 427 (p:=r0427Packed) (d:=r0427Den) (b:=1928) r0427Bits r0427Scale (by decide) r0427S0N2708
#print axioms r0427
end HopfSpec.MixedReport.FrozenRows.RowBatch
