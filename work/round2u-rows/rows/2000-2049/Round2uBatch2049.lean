import Round2uBatch2049P0
import Round2uBatch2049P1
import Round2uBatch2049P2
import Round2uBatch2049P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2049S0N1536 : Budget r2049Packed 2049 r2049Den 0 1536 96 := @join r2049Packed 2049 r2049Den 0 768 768 48 48 r2049Part0 r2049Part1
private theorem r2049S1536N1172 : Budget r2049Packed 2049 r2049Den 1536 1172 412 := @join r2049Packed 2049 r2049Den 1536 768 404 387 25 r2049Part2 r2049Part3
private theorem r2049S0N2708 : Budget r2049Packed 2049 r2049Den 0 2708 508 := @join r2049Packed 2049 r2049Den 0 1536 1172 96 412 r2049S0N1536 r2049S1536N1172
theorem r2049 : (∑ j : Row, |coeff 2049 j|) ≤ 8/10^11 :=
  close_row 2049 (p:=r2049Packed) (d:=r2049Den) (b:=508) r2049Bits r2049Scale (by decide) r2049S0N2708
#print axioms r2049
end HopfSpec.MixedReport.FrozenRows.RowBatch
