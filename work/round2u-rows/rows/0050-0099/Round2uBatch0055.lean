import Round2uBatch0055P0
import Round2uBatch0055P1
import Round2uBatch0055P2
import Round2uBatch0055P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0055S0N1536 : Budget r0055Packed 55 r0055Den 0 1536 1497 := @join r0055Packed 55 r0055Den 0 768 768 719 778 r0055Part0 r0055Part1
private theorem r0055S1536N1172 : Budget r0055Packed 55 r0055Den 1536 1172 829 := @join r0055Packed 55 r0055Den 1536 768 404 804 25 r0055Part2 r0055Part3
private theorem r0055S0N2708 : Budget r0055Packed 55 r0055Den 0 2708 2326 := @join r0055Packed 55 r0055Den 0 1536 1172 1497 829 r0055S0N1536 r0055S1536N1172
theorem r0055 : (∑ j : Row, |coeff 55 j|) ≤ 8/10^11 :=
  close_row 55 (p:=r0055Packed) (d:=r0055Den) (b:=2326) r0055Bits r0055Scale (by decide) r0055S0N2708
#print axioms r0055
end HopfSpec.MixedReport.FrozenRows.RowBatch
