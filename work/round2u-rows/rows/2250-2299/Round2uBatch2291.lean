import Round2uBatch2291P0
import Round2uBatch2291P1
import Round2uBatch2291P2
import Round2uBatch2291P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2291S0N1536 : Budget r2291Packed 2291 r2291Den 0 1536 96 := @join r2291Packed 2291 r2291Den 0 768 768 48 48 r2291Part0 r2291Part1
private theorem r2291S1536N1172 : Budget r2291Packed 2291 r2291Den 1536 1172 192 := @join r2291Packed 2291 r2291Den 1536 768 404 113 79 r2291Part2 r2291Part3
private theorem r2291S0N2708 : Budget r2291Packed 2291 r2291Den 0 2708 288 := @join r2291Packed 2291 r2291Den 0 1536 1172 96 192 r2291S0N1536 r2291S1536N1172
theorem r2291 : (∑ j : Row, |coeff 2291 j|) ≤ 8/10^11 :=
  close_row 2291 (p:=r2291Packed) (d:=r2291Den) (b:=288) r2291Bits r2291Scale (by decide) r2291S0N2708
#print axioms r2291
end HopfSpec.MixedReport.FrozenRows.RowBatch
