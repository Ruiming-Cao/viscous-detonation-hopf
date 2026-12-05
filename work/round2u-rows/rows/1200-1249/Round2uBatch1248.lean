import Round2uBatch1248P0
import Round2uBatch1248P1
import Round2uBatch1248P2
import Round2uBatch1248P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1248S0N1536 : Budget r1248Packed 1248 r1248Den 0 1536 320 := @join r1248Packed 1248 r1248Den 0 768 768 48 272 r1248Part0 r1248Part1
private theorem r1248S1536N1172 : Budget r1248Packed 1248 r1248Den 1536 1172 600 := @join r1248Packed 1248 r1248Den 1536 768 404 575 25 r1248Part2 r1248Part3
private theorem r1248S0N2708 : Budget r1248Packed 1248 r1248Den 0 2708 920 := @join r1248Packed 1248 r1248Den 0 1536 1172 320 600 r1248S0N1536 r1248S1536N1172
theorem r1248 : (∑ j : Row, |coeff 1248 j|) ≤ 8/10^11 :=
  close_row 1248 (p:=r1248Packed) (d:=r1248Den) (b:=920) r1248Bits r1248Scale (by decide) r1248S0N2708
#print axioms r1248
end HopfSpec.MixedReport.FrozenRows.RowBatch
