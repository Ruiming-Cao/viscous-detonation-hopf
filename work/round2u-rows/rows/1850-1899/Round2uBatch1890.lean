import Round2uBatch1890P0
import Round2uBatch1890P1
import Round2uBatch1890P2
import Round2uBatch1890P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1890S0N1536 : Budget r1890Packed 1890 r1890Den 0 1536 96 := @join r1890Packed 1890 r1890Den 0 768 768 48 48 r1890Part0 r1890Part1
private theorem r1890S1536N1172 : Budget r1890Packed 1890 r1890Den 1536 1172 1090 := @join r1890Packed 1890 r1890Den 1536 768 404 1065 25 r1890Part2 r1890Part3
private theorem r1890S0N2708 : Budget r1890Packed 1890 r1890Den 0 2708 1186 := @join r1890Packed 1890 r1890Den 0 1536 1172 96 1090 r1890S0N1536 r1890S1536N1172
theorem r1890 : (∑ j : Row, |coeff 1890 j|) ≤ 8/10^11 :=
  close_row 1890 (p:=r1890Packed) (d:=r1890Den) (b:=1186) r1890Bits r1890Scale (by decide) r1890S0N2708
#print axioms r1890
end HopfSpec.MixedReport.FrozenRows.RowBatch
