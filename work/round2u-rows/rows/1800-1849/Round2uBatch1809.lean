import Round2uBatch1809P0
import Round2uBatch1809P1
import Round2uBatch1809P2
import Round2uBatch1809P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1809S0N1536 : Budget r1809Packed 1809 r1809Den 0 1536 96 := @join r1809Packed 1809 r1809Den 0 768 768 48 48 r1809Part0 r1809Part1
private theorem r1809S1536N1172 : Budget r1809Packed 1809 r1809Den 1536 1172 921 := @join r1809Packed 1809 r1809Den 1536 768 404 896 25 r1809Part2 r1809Part3
private theorem r1809S0N2708 : Budget r1809Packed 1809 r1809Den 0 2708 1017 := @join r1809Packed 1809 r1809Den 0 1536 1172 96 921 r1809S0N1536 r1809S1536N1172
theorem r1809 : (∑ j : Row, |coeff 1809 j|) ≤ 8/10^11 :=
  close_row 1809 (p:=r1809Packed) (d:=r1809Den) (b:=1017) r1809Bits r1809Scale (by decide) r1809S0N2708
#print axioms r1809
end HopfSpec.MixedReport.FrozenRows.RowBatch
