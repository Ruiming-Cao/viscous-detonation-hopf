import Round2uBatch1165P0
import Round2uBatch1165P1
import Round2uBatch1165P2
import Round2uBatch1165P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1165S0N1536 : Budget r1165Packed 1165 r1165Den 0 1536 743 := @join r1165Packed 1165 r1165Den 0 768 768 48 695 r1165Part0 r1165Part1
private theorem r1165S1536N1172 : Budget r1165Packed 1165 r1165Den 1536 1172 1310 := @join r1165Packed 1165 r1165Den 1536 768 404 1285 25 r1165Part2 r1165Part3
private theorem r1165S0N2708 : Budget r1165Packed 1165 r1165Den 0 2708 2053 := @join r1165Packed 1165 r1165Den 0 1536 1172 743 1310 r1165S0N1536 r1165S1536N1172
theorem r1165 : (∑ j : Row, |coeff 1165 j|) ≤ 8/10^11 :=
  close_row 1165 (p:=r1165Packed) (d:=r1165Den) (b:=2053) r1165Bits r1165Scale (by decide) r1165S0N2708
#print axioms r1165
end HopfSpec.MixedReport.FrozenRows.RowBatch
