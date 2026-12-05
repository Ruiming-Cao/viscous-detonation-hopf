import Round2uBatch0939P0
import Round2uBatch0939P1
import Round2uBatch0939P2
import Round2uBatch0939P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0939S0N1536 : Budget r0939Packed 939 r0939Den 0 1536 716 := @join r0939Packed 939 r0939Den 0 768 768 48 668 r0939Part0 r0939Part1
private theorem r0939S1536N1172 : Budget r0939Packed 939 r0939Den 1536 1172 777 := @join r0939Packed 939 r0939Den 1536 768 404 752 25 r0939Part2 r0939Part3
private theorem r0939S0N2708 : Budget r0939Packed 939 r0939Den 0 2708 1493 := @join r0939Packed 939 r0939Den 0 1536 1172 716 777 r0939S0N1536 r0939S1536N1172
theorem r0939 : (∑ j : Row, |coeff 939 j|) ≤ 8/10^11 :=
  close_row 939 (p:=r0939Packed) (d:=r0939Den) (b:=1493) r0939Bits r0939Scale (by decide) r0939S0N2708
#print axioms r0939
end HopfSpec.MixedReport.FrozenRows.RowBatch
