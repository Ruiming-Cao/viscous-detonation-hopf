import Round2uBatch1742P0
import Round2uBatch1742P1
import Round2uBatch1742P2
import Round2uBatch1742P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1742S0N1536 : Budget r1742Packed 1742 r1742Den 0 1536 96 := @join r1742Packed 1742 r1742Den 0 768 768 48 48 r1742Part0 r1742Part1
private theorem r1742S1536N1172 : Budget r1742Packed 1742 r1742Den 1536 1172 1701 := @join r1742Packed 1742 r1742Den 1536 768 404 1676 25 r1742Part2 r1742Part3
private theorem r1742S0N2708 : Budget r1742Packed 1742 r1742Den 0 2708 1797 := @join r1742Packed 1742 r1742Den 0 1536 1172 96 1701 r1742S0N1536 r1742S1536N1172
theorem r1742 : (∑ j : Row, |coeff 1742 j|) ≤ 8/10^11 :=
  close_row 1742 (p:=r1742Packed) (d:=r1742Den) (b:=1797) r1742Bits r1742Scale (by decide) r1742S0N2708
#print axioms r1742
end HopfSpec.MixedReport.FrozenRows.RowBatch
