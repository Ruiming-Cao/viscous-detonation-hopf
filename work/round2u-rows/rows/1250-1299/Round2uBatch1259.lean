import Round2uBatch1259P0
import Round2uBatch1259P1
import Round2uBatch1259P2
import Round2uBatch1259P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1259S0N1536 : Budget r1259Packed 1259 r1259Den 0 1536 411 := @join r1259Packed 1259 r1259Den 0 768 768 48 363 r1259Part0 r1259Part1
private theorem r1259S1536N1172 : Budget r1259Packed 1259 r1259Den 1536 1172 773 := @join r1259Packed 1259 r1259Den 1536 768 404 748 25 r1259Part2 r1259Part3
private theorem r1259S0N2708 : Budget r1259Packed 1259 r1259Den 0 2708 1184 := @join r1259Packed 1259 r1259Den 0 1536 1172 411 773 r1259S0N1536 r1259S1536N1172
theorem r1259 : (∑ j : Row, |coeff 1259 j|) ≤ 8/10^11 :=
  close_row 1259 (p:=r1259Packed) (d:=r1259Den) (b:=1184) r1259Bits r1259Scale (by decide) r1259S0N2708
#print axioms r1259
end HopfSpec.MixedReport.FrozenRows.RowBatch
