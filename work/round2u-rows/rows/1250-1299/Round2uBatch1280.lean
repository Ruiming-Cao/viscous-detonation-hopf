import Round2uBatch1280P0
import Round2uBatch1280P1
import Round2uBatch1280P2
import Round2uBatch1280P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1280S0N1536 : Budget r1280Packed 1280 r1280Den 0 1536 324 := @join r1280Packed 1280 r1280Den 0 768 768 48 276 r1280Part0 r1280Part1
private theorem r1280S1536N1172 : Budget r1280Packed 1280 r1280Den 1536 1172 612 := @join r1280Packed 1280 r1280Den 1536 768 404 587 25 r1280Part2 r1280Part3
private theorem r1280S0N2708 : Budget r1280Packed 1280 r1280Den 0 2708 936 := @join r1280Packed 1280 r1280Den 0 1536 1172 324 612 r1280S0N1536 r1280S1536N1172
theorem r1280 : (∑ j : Row, |coeff 1280 j|) ≤ 8/10^11 :=
  close_row 1280 (p:=r1280Packed) (d:=r1280Den) (b:=936) r1280Bits r1280Scale (by decide) r1280S0N2708
#print axioms r1280
end HopfSpec.MixedReport.FrozenRows.RowBatch
