import Round2uBatch1425P0
import Round2uBatch1425P1
import Round2uBatch1425P2
import Round2uBatch1425P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1425S0N1536 : Budget r1425Packed 1425 r1425Den 0 1536 288 := @join r1425Packed 1425 r1425Den 0 768 768 48 240 r1425Part0 r1425Part1
private theorem r1425S1536N1172 : Budget r1425Packed 1425 r1425Den 1536 1172 1452 := @join r1425Packed 1425 r1425Den 1536 768 404 1427 25 r1425Part2 r1425Part3
private theorem r1425S0N2708 : Budget r1425Packed 1425 r1425Den 0 2708 1740 := @join r1425Packed 1425 r1425Den 0 1536 1172 288 1452 r1425S0N1536 r1425S1536N1172
theorem r1425 : (∑ j : Row, |coeff 1425 j|) ≤ 8/10^11 :=
  close_row 1425 (p:=r1425Packed) (d:=r1425Den) (b:=1740) r1425Bits r1425Scale (by decide) r1425S0N2708
#print axioms r1425
end HopfSpec.MixedReport.FrozenRows.RowBatch
