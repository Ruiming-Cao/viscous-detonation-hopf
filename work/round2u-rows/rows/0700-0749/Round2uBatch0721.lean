import Round2uBatch0721P0
import Round2uBatch0721P1
import Round2uBatch0721P2
import Round2uBatch0721P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0721S0N1536 : Budget r0721Packed 721 r0721Den 0 1536 1470 := @join r0721Packed 721 r0721Den 0 768 768 155 1315 r0721Part0 r0721Part1
private theorem r0721S1536N1172 : Budget r0721Packed 721 r0721Den 1536 1172 1396 := @join r0721Packed 721 r0721Den 1536 768 404 1371 25 r0721Part2 r0721Part3
private theorem r0721S0N2708 : Budget r0721Packed 721 r0721Den 0 2708 2866 := @join r0721Packed 721 r0721Den 0 1536 1172 1470 1396 r0721S0N1536 r0721S1536N1172
theorem r0721 : (∑ j : Row, |coeff 721 j|) ≤ 8/10^11 :=
  close_row 721 (p:=r0721Packed) (d:=r0721Den) (b:=2866) r0721Bits r0721Scale (by decide) r0721S0N2708
#print axioms r0721
end HopfSpec.MixedReport.FrozenRows.RowBatch
