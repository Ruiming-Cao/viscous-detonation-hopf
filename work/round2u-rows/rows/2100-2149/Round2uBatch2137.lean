import Round2uBatch2137P0
import Round2uBatch2137P1
import Round2uBatch2137P2
import Round2uBatch2137P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2137S0N1536 : Budget r2137Packed 2137 r2137Den 0 1536 96 := @join r2137Packed 2137 r2137Den 0 768 768 48 48 r2137Part0 r2137Part1
private theorem r2137S1536N1172 : Budget r2137Packed 2137 r2137Den 1536 1172 200 := @join r2137Packed 2137 r2137Den 1536 768 404 175 25 r2137Part2 r2137Part3
private theorem r2137S0N2708 : Budget r2137Packed 2137 r2137Den 0 2708 296 := @join r2137Packed 2137 r2137Den 0 1536 1172 96 200 r2137S0N1536 r2137S1536N1172
theorem r2137 : (∑ j : Row, |coeff 2137 j|) ≤ 8/10^11 :=
  close_row 2137 (p:=r2137Packed) (d:=r2137Den) (b:=296) r2137Bits r2137Scale (by decide) r2137S0N2708
#print axioms r2137
end HopfSpec.MixedReport.FrozenRows.RowBatch
