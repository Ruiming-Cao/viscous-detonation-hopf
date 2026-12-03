import Round2uBatch0322P0
import Round2uBatch0322P1
import Round2uBatch0322P2
import Round2uBatch0322P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0322S0N1536 : Budget r0322Packed 322 r0322Den 0 1536 3662 := @join r0322Packed 322 r0322Den 0 768 768 1361 2301 r0322Part0 r0322Part1
private theorem r0322S1536N1172 : Budget r0322Packed 322 r0322Den 1536 1172 2216 := @join r0322Packed 322 r0322Den 1536 768 404 2191 25 r0322Part2 r0322Part3
private theorem r0322S0N2708 : Budget r0322Packed 322 r0322Den 0 2708 5878 := @join r0322Packed 322 r0322Den 0 1536 1172 3662 2216 r0322S0N1536 r0322S1536N1172
theorem r0322 : (∑ j : Row, |coeff 322 j|) ≤ 8/10^11 :=
  close_row 322 (p:=r0322Packed) (d:=r0322Den) (b:=5878) r0322Bits r0322Scale (by decide) r0322S0N2708
#print axioms r0322
end HopfSpec.MixedReport.FrozenRows.RowBatch
