import Round2uBatch2563P0
import Round2uBatch2563P1
import Round2uBatch2563P2
import Round2uBatch2563P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2563S0N1536 : Budget r2563Packed 2563 r2563Den 0 1536 96 := @join r2563Packed 2563 r2563Den 0 768 768 48 48 r2563Part0 r2563Part1
private theorem r2563S1536N1172 : Budget r2563Packed 2563 r2563Den 1536 1172 577 := @join r2563Packed 2563 r2563Den 1536 768 404 48 529 r2563Part2 r2563Part3
private theorem r2563S0N2708 : Budget r2563Packed 2563 r2563Den 0 2708 673 := @join r2563Packed 2563 r2563Den 0 1536 1172 96 577 r2563S0N1536 r2563S1536N1172
theorem r2563 : (∑ j : Row, |coeff 2563 j|) ≤ 8/10^11 :=
  close_row 2563 (p:=r2563Packed) (d:=r2563Den) (b:=673) r2563Bits r2563Scale (by decide) r2563S0N2708
#print axioms r2563
end HopfSpec.MixedReport.FrozenRows.RowBatch
