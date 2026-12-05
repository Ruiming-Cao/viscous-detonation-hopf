import Round2uBatch1384P0
import Round2uBatch1384P1
import Round2uBatch1384P2
import Round2uBatch1384P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1384S0N1536 : Budget r1384Packed 1384 r1384Den 0 1536 214 := @join r1384Packed 1384 r1384Den 0 768 768 48 166 r1384Part0 r1384Part1
private theorem r1384S1536N1172 : Budget r1384Packed 1384 r1384Den 1536 1172 570 := @join r1384Packed 1384 r1384Den 1536 768 404 545 25 r1384Part2 r1384Part3
private theorem r1384S0N2708 : Budget r1384Packed 1384 r1384Den 0 2708 784 := @join r1384Packed 1384 r1384Den 0 1536 1172 214 570 r1384S0N1536 r1384S1536N1172
theorem r1384 : (∑ j : Row, |coeff 1384 j|) ≤ 8/10^11 :=
  close_row 1384 (p:=r1384Packed) (d:=r1384Den) (b:=784) r1384Bits r1384Scale (by decide) r1384S0N2708
#print axioms r1384
end HopfSpec.MixedReport.FrozenRows.RowBatch
