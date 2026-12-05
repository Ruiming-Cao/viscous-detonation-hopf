import Round2uBatch1642P0
import Round2uBatch1642P1
import Round2uBatch1642P2
import Round2uBatch1642P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1642S0N1536 : Budget r1642Packed 1642 r1642Den 0 1536 96 := @join r1642Packed 1642 r1642Den 0 768 768 48 48 r1642Part0 r1642Part1
private theorem r1642S1536N1172 : Budget r1642Packed 1642 r1642Den 1536 1172 2256 := @join r1642Packed 1642 r1642Den 1536 768 404 2231 25 r1642Part2 r1642Part3
private theorem r1642S0N2708 : Budget r1642Packed 1642 r1642Den 0 2708 2352 := @join r1642Packed 1642 r1642Den 0 1536 1172 96 2256 r1642S0N1536 r1642S1536N1172
theorem r1642 : (∑ j : Row, |coeff 1642 j|) ≤ 8/10^11 :=
  close_row 1642 (p:=r1642Packed) (d:=r1642Den) (b:=2352) r1642Bits r1642Scale (by decide) r1642S0N2708
#print axioms r1642
end HopfSpec.MixedReport.FrozenRows.RowBatch
