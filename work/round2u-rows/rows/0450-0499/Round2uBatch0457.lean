import Round2uBatch0457P0
import Round2uBatch0457P1
import Round2uBatch0457P2
import Round2uBatch0457P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0457S0N1536 : Budget r0457Packed 457 r0457Den 0 1536 1938 := @join r0457Packed 457 r0457Den 0 768 768 568 1370 r0457Part0 r0457Part1
private theorem r0457S1536N1172 : Budget r0457Packed 457 r0457Den 1536 1172 1386 := @join r0457Packed 457 r0457Den 1536 768 404 1361 25 r0457Part2 r0457Part3
private theorem r0457S0N2708 : Budget r0457Packed 457 r0457Den 0 2708 3324 := @join r0457Packed 457 r0457Den 0 1536 1172 1938 1386 r0457S0N1536 r0457S1536N1172
theorem r0457 : (∑ j : Row, |coeff 457 j|) ≤ 8/10^11 :=
  close_row 457 (p:=r0457Packed) (d:=r0457Den) (b:=3324) r0457Bits r0457Scale (by decide) r0457S0N2708
#print axioms r0457
end HopfSpec.MixedReport.FrozenRows.RowBatch
