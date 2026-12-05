import Round2uBatch1157P0
import Round2uBatch1157P1
import Round2uBatch1157P2
import Round2uBatch1157P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1157S0N1536 : Budget r1157Packed 1157 r1157Den 0 1536 728 := @join r1157Packed 1157 r1157Den 0 768 768 48 680 r1157Part0 r1157Part1
private theorem r1157S1536N1172 : Budget r1157Packed 1157 r1157Den 1536 1172 1423 := @join r1157Packed 1157 r1157Den 1536 768 404 1398 25 r1157Part2 r1157Part3
private theorem r1157S0N2708 : Budget r1157Packed 1157 r1157Den 0 2708 2151 := @join r1157Packed 1157 r1157Den 0 1536 1172 728 1423 r1157S0N1536 r1157S1536N1172
theorem r1157 : (∑ j : Row, |coeff 1157 j|) ≤ 8/10^11 :=
  close_row 1157 (p:=r1157Packed) (d:=r1157Den) (b:=2151) r1157Bits r1157Scale (by decide) r1157S0N2708
#print axioms r1157
end HopfSpec.MixedReport.FrozenRows.RowBatch
