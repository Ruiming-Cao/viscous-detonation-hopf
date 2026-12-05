import Round2uBatch2369P0
import Round2uBatch2369P1
import Round2uBatch2369P2
import Round2uBatch2369P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2369S0N1536 : Budget r2369Packed 2369 r2369Den 0 1536 96 := @join r2369Packed 2369 r2369Den 0 768 768 48 48 r2369Part0 r2369Part1
private theorem r2369S1536N1172 : Budget r2369Packed 2369 r2369Den 1536 1172 589 := @join r2369Packed 2369 r2369Den 1536 768 404 48 541 r2369Part2 r2369Part3
private theorem r2369S0N2708 : Budget r2369Packed 2369 r2369Den 0 2708 685 := @join r2369Packed 2369 r2369Den 0 1536 1172 96 589 r2369S0N1536 r2369S1536N1172
theorem r2369 : (∑ j : Row, |coeff 2369 j|) ≤ 8/10^11 :=
  close_row 2369 (p:=r2369Packed) (d:=r2369Den) (b:=685) r2369Bits r2369Scale (by decide) r2369S0N2708
#print axioms r2369
end HopfSpec.MixedReport.FrozenRows.RowBatch
