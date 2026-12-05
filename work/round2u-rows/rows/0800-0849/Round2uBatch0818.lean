import Round2uBatch0818P0
import Round2uBatch0818P1
import Round2uBatch0818P2
import Round2uBatch0818P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0818S0N1536 : Budget r0818Packed 818 r0818Den 0 1536 2191 := @join r0818Packed 818 r0818Den 0 768 768 48 2143 r0818Part0 r0818Part1
private theorem r0818S1536N1172 : Budget r0818Packed 818 r0818Den 1536 1172 2296 := @join r0818Packed 818 r0818Den 1536 768 404 2271 25 r0818Part2 r0818Part3
private theorem r0818S0N2708 : Budget r0818Packed 818 r0818Den 0 2708 4487 := @join r0818Packed 818 r0818Den 0 1536 1172 2191 2296 r0818S0N1536 r0818S1536N1172
theorem r0818 : (∑ j : Row, |coeff 818 j|) ≤ 8/10^11 :=
  close_row 818 (p:=r0818Packed) (d:=r0818Den) (b:=4487) r0818Bits r0818Scale (by decide) r0818S0N2708
#print axioms r0818
end HopfSpec.MixedReport.FrozenRows.RowBatch
