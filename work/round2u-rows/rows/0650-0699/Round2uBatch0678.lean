import Round2uBatch0678P0
import Round2uBatch0678P1
import Round2uBatch0678P2
import Round2uBatch0678P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0678S0N1536 : Budget r0678Packed 678 r0678Den 0 1536 2630 := @join r0678Packed 678 r0678Den 0 768 768 337 2293 r0678Part0 r0678Part1
private theorem r0678S1536N1172 : Budget r0678Packed 678 r0678Den 1536 1172 2326 := @join r0678Packed 678 r0678Den 1536 768 404 2301 25 r0678Part2 r0678Part3
private theorem r0678S0N2708 : Budget r0678Packed 678 r0678Den 0 2708 4956 := @join r0678Packed 678 r0678Den 0 1536 1172 2630 2326 r0678S0N1536 r0678S1536N1172
theorem r0678 : (∑ j : Row, |coeff 678 j|) ≤ 8/10^11 :=
  close_row 678 (p:=r0678Packed) (d:=r0678Den) (b:=4956) r0678Bits r0678Scale (by decide) r0678S0N2708
#print axioms r0678
end HopfSpec.MixedReport.FrozenRows.RowBatch
