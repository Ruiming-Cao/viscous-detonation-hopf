import Round2uBatch1746P0
import Round2uBatch1746P1
import Round2uBatch1746P2
import Round2uBatch1746P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1746S0N1536 : Budget r1746Packed 1746 r1746Den 0 1536 96 := @join r1746Packed 1746 r1746Den 0 768 768 48 48 r1746Part0 r1746Part1
private theorem r1746S1536N1172 : Budget r1746Packed 1746 r1746Den 1536 1172 1601 := @join r1746Packed 1746 r1746Den 1536 768 404 1575 26 r1746Part2 r1746Part3
private theorem r1746S0N2708 : Budget r1746Packed 1746 r1746Den 0 2708 1697 := @join r1746Packed 1746 r1746Den 0 1536 1172 96 1601 r1746S0N1536 r1746S1536N1172
theorem r1746 : (∑ j : Row, |coeff 1746 j|) ≤ 8/10^11 :=
  close_row 1746 (p:=r1746Packed) (d:=r1746Den) (b:=1697) r1746Bits r1746Scale (by decide) r1746S0N2708
#print axioms r1746
end HopfSpec.MixedReport.FrozenRows.RowBatch
