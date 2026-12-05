import Round2uBatch2084P0
import Round2uBatch2084P1
import Round2uBatch2084P2
import Round2uBatch2084P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2084S0N1536 : Budget r2084Packed 2084 r2084Den 0 1536 96 := @join r2084Packed 2084 r2084Den 0 768 768 48 48 r2084Part0 r2084Part1
private theorem r2084S1536N1172 : Budget r2084Packed 2084 r2084Den 1536 1172 168 := @join r2084Packed 2084 r2084Den 1536 768 404 143 25 r2084Part2 r2084Part3
private theorem r2084S0N2708 : Budget r2084Packed 2084 r2084Den 0 2708 264 := @join r2084Packed 2084 r2084Den 0 1536 1172 96 168 r2084S0N1536 r2084S1536N1172
theorem r2084 : (∑ j : Row, |coeff 2084 j|) ≤ 8/10^11 :=
  close_row 2084 (p:=r2084Packed) (d:=r2084Den) (b:=264) r2084Bits r2084Scale (by decide) r2084S0N2708
#print axioms r2084
end HopfSpec.MixedReport.FrozenRows.RowBatch
