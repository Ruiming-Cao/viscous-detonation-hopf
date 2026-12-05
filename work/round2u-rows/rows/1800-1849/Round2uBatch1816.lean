import Round2uBatch1816P0
import Round2uBatch1816P1
import Round2uBatch1816P2
import Round2uBatch1816P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1816S0N1536 : Budget r1816Packed 1816 r1816Den 0 1536 96 := @join r1816Packed 1816 r1816Den 0 768 768 48 48 r1816Part0 r1816Part1
private theorem r1816S1536N1172 : Budget r1816Packed 1816 r1816Den 1536 1172 389 := @join r1816Packed 1816 r1816Den 1536 768 404 364 25 r1816Part2 r1816Part3
private theorem r1816S0N2708 : Budget r1816Packed 1816 r1816Den 0 2708 485 := @join r1816Packed 1816 r1816Den 0 1536 1172 96 389 r1816S0N1536 r1816S1536N1172
theorem r1816 : (∑ j : Row, |coeff 1816 j|) ≤ 8/10^11 :=
  close_row 1816 (p:=r1816Packed) (d:=r1816Den) (b:=485) r1816Bits r1816Scale (by decide) r1816S0N2708
#print axioms r1816
end HopfSpec.MixedReport.FrozenRows.RowBatch
