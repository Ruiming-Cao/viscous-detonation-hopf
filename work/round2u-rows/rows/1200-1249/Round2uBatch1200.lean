import Round2uBatch1200P0
import Round2uBatch1200P1
import Round2uBatch1200P2
import Round2uBatch1200P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1200S0N1536 : Budget r1200Packed 1200 r1200Den 0 1536 393 := @join r1200Packed 1200 r1200Den 0 768 768 48 345 r1200Part0 r1200Part1
private theorem r1200S1536N1172 : Budget r1200Packed 1200 r1200Den 1536 1172 632 := @join r1200Packed 1200 r1200Den 1536 768 404 607 25 r1200Part2 r1200Part3
private theorem r1200S0N2708 : Budget r1200Packed 1200 r1200Den 0 2708 1025 := @join r1200Packed 1200 r1200Den 0 1536 1172 393 632 r1200S0N1536 r1200S1536N1172
theorem r1200 : (∑ j : Row, |coeff 1200 j|) ≤ 8/10^11 :=
  close_row 1200 (p:=r1200Packed) (d:=r1200Den) (b:=1025) r1200Bits r1200Scale (by decide) r1200S0N2708
#print axioms r1200
end HopfSpec.MixedReport.FrozenRows.RowBatch
