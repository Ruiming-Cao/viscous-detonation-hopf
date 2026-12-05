import Round2uBatch1721P0
import Round2uBatch1721P1
import Round2uBatch1721P2
import Round2uBatch1721P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1721S0N1536 : Budget r1721Packed 1721 r1721Den 0 1536 96 := @join r1721Packed 1721 r1721Den 0 768 768 48 48 r1721Part0 r1721Part1
private theorem r1721S1536N1172 : Budget r1721Packed 1721 r1721Den 1536 1172 1100 := @join r1721Packed 1721 r1721Den 1536 768 404 1075 25 r1721Part2 r1721Part3
private theorem r1721S0N2708 : Budget r1721Packed 1721 r1721Den 0 2708 1196 := @join r1721Packed 1721 r1721Den 0 1536 1172 96 1100 r1721S0N1536 r1721S1536N1172
theorem r1721 : (∑ j : Row, |coeff 1721 j|) ≤ 8/10^11 :=
  close_row 1721 (p:=r1721Packed) (d:=r1721Den) (b:=1196) r1721Bits r1721Scale (by decide) r1721S0N2708
#print axioms r1721
end HopfSpec.MixedReport.FrozenRows.RowBatch
