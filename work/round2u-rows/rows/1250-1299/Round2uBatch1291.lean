import Round2uBatch1291P0
import Round2uBatch1291P1
import Round2uBatch1291P2
import Round2uBatch1291P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1291S0N1536 : Budget r1291Packed 1291 r1291Den 0 1536 398 := @join r1291Packed 1291 r1291Den 0 768 768 48 350 r1291Part0 r1291Part1
private theorem r1291S1536N1172 : Budget r1291Packed 1291 r1291Den 1536 1172 823 := @join r1291Packed 1291 r1291Den 1536 768 404 798 25 r1291Part2 r1291Part3
private theorem r1291S0N2708 : Budget r1291Packed 1291 r1291Den 0 2708 1221 := @join r1291Packed 1291 r1291Den 0 1536 1172 398 823 r1291S0N1536 r1291S1536N1172
theorem r1291 : (∑ j : Row, |coeff 1291 j|) ≤ 8/10^11 :=
  close_row 1291 (p:=r1291Packed) (d:=r1291Den) (b:=1221) r1291Bits r1291Scale (by decide) r1291S0N2708
#print axioms r1291
end HopfSpec.MixedReport.FrozenRows.RowBatch
