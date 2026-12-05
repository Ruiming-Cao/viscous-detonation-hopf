import Round2uBatch1781P0
import Round2uBatch1781P1
import Round2uBatch1781P2
import Round2uBatch1781P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1781S0N1536 : Budget r1781Packed 1781 r1781Den 0 1536 96 := @join r1781Packed 1781 r1781Den 0 768 768 48 48 r1781Part0 r1781Part1
private theorem r1781S1536N1172 : Budget r1781Packed 1781 r1781Den 1536 1172 917 := @join r1781Packed 1781 r1781Den 1536 768 404 891 26 r1781Part2 r1781Part3
private theorem r1781S0N2708 : Budget r1781Packed 1781 r1781Den 0 2708 1013 := @join r1781Packed 1781 r1781Den 0 1536 1172 96 917 r1781S0N1536 r1781S1536N1172
theorem r1781 : (∑ j : Row, |coeff 1781 j|) ≤ 8/10^11 :=
  close_row 1781 (p:=r1781Packed) (d:=r1781Den) (b:=1013) r1781Bits r1781Scale (by decide) r1781S0N2708
#print axioms r1781
end HopfSpec.MixedReport.FrozenRows.RowBatch
