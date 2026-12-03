import Round2uBatch0455P0
import Round2uBatch0455P1
import Round2uBatch0455P2
import Round2uBatch0455P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0455S0N1536 : Budget r0455Packed 455 r0455Den 0 1536 1155 := @join r0455Packed 455 r0455Den 0 768 768 375 780 r0455Part0 r0455Part1
private theorem r0455S1536N1172 : Budget r0455Packed 455 r0455Den 1536 1172 820 := @join r0455Packed 455 r0455Den 1536 768 404 795 25 r0455Part2 r0455Part3
private theorem r0455S0N2708 : Budget r0455Packed 455 r0455Den 0 2708 1975 := @join r0455Packed 455 r0455Den 0 1536 1172 1155 820 r0455S0N1536 r0455S1536N1172
theorem r0455 : (∑ j : Row, |coeff 455 j|) ≤ 8/10^11 :=
  close_row 455 (p:=r0455Packed) (d:=r0455Den) (b:=1975) r0455Bits r0455Scale (by decide) r0455S0N2708
#print axioms r0455
end HopfSpec.MixedReport.FrozenRows.RowBatch
