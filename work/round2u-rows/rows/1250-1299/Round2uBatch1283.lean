import Round2uBatch1283P0
import Round2uBatch1283P1
import Round2uBatch1283P2
import Round2uBatch1283P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1283S0N1536 : Budget r1283Packed 1283 r1283Den 0 1536 393 := @join r1283Packed 1283 r1283Den 0 768 768 48 345 r1283Part0 r1283Part1
private theorem r1283S1536N1172 : Budget r1283Packed 1283 r1283Den 1536 1172 776 := @join r1283Packed 1283 r1283Den 1536 768 404 751 25 r1283Part2 r1283Part3
private theorem r1283S0N2708 : Budget r1283Packed 1283 r1283Den 0 2708 1169 := @join r1283Packed 1283 r1283Den 0 1536 1172 393 776 r1283S0N1536 r1283S1536N1172
theorem r1283 : (∑ j : Row, |coeff 1283 j|) ≤ 8/10^11 :=
  close_row 1283 (p:=r1283Packed) (d:=r1283Den) (b:=1169) r1283Bits r1283Scale (by decide) r1283S0N2708
#print axioms r1283
end HopfSpec.MixedReport.FrozenRows.RowBatch
