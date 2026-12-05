import Round2uBatch1091P0
import Round2uBatch1091P1
import Round2uBatch1091P2
import Round2uBatch1091P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1091S0N1536 : Budget r1091Packed 1091 r1091Den 0 1536 584 := @join r1091Packed 1091 r1091Den 0 768 768 48 536 r1091Part0 r1091Part1
private theorem r1091S1536N1172 : Budget r1091Packed 1091 r1091Den 1536 1172 782 := @join r1091Packed 1091 r1091Den 1536 768 404 757 25 r1091Part2 r1091Part3
private theorem r1091S0N2708 : Budget r1091Packed 1091 r1091Den 0 2708 1366 := @join r1091Packed 1091 r1091Den 0 1536 1172 584 782 r1091S0N1536 r1091S1536N1172
theorem r1091 : (∑ j : Row, |coeff 1091 j|) ≤ 8/10^11 :=
  close_row 1091 (p:=r1091Packed) (d:=r1091Den) (b:=1366) r1091Bits r1091Scale (by decide) r1091S0N2708
#print axioms r1091
end HopfSpec.MixedReport.FrozenRows.RowBatch
