import Round2uBatch2397P0
import Round2uBatch2397P1
import Round2uBatch2397P2
import Round2uBatch2397P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2397S0N1536 : Budget r2397Packed 2397 r2397Den 0 1536 96 := @join r2397Packed 2397 r2397Den 0 768 768 48 48 r2397Part0 r2397Part1
private theorem r2397S1536N1172 : Budget r2397Packed 2397 r2397Den 1536 1172 1042 := @join r2397Packed 2397 r2397Den 1536 768 404 48 994 r2397Part2 r2397Part3
private theorem r2397S0N2708 : Budget r2397Packed 2397 r2397Den 0 2708 1138 := @join r2397Packed 2397 r2397Den 0 1536 1172 96 1042 r2397S0N1536 r2397S1536N1172
theorem r2397 : (∑ j : Row, |coeff 2397 j|) ≤ 8/10^11 :=
  close_row 2397 (p:=r2397Packed) (d:=r2397Den) (b:=1138) r2397Bits r2397Scale (by decide) r2397S0N2708
#print axioms r2397
end HopfSpec.MixedReport.FrozenRows.RowBatch
